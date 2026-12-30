import dataclasses
import sys
import time
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path
from typing import Iterable, Iterator, Optional

from antlr.ast.SquirrelAstVisitor import SquirrelAstVisitor
from antlr.ast.SquirrelNode import SquirrelNode
from antlr.ast.nodes import (
	AnonymousFunction,
	ClassDeclare,
	CloneExpression,
	DefaultCase,
	DeleteOperation,
	EnumStatement,
	ForStatement,
	ForeachStatement,
	FunctionDeclare,
	FunctionTableSlot,
	IfStatement,
	IndexAssign,
	Lambda,
	LocalFunction,
	LocalVariable,
	LogicalNotOp,
	PredecrementOp,
	PreincrementOp,
	Program,
	ResumeExpression,
	ReturnStatement,
	Statement,
	StatementBlock,
	SwitchCase,
	SwitchStatement,
	TernaryOp,
	ThrowStatement,
	TryCatch,
	TypeofOp,
	UnaryMinusOp,
	WhileStatement,
	YieldStatement,
	BitwiseNotOp,
)

ROOT_DIR = Path(__file__).resolve().parent.parent.parent
TARGET_DIRS = [
	# ROOT_DIR / "mod_legends",
	ROOT_DIR / "scripts",
]

# Compound/block statements that naturally end with '}' or an inner statement
# rather than requiring a trailing semicolon.
EXEMPT_STATEMENT_TYPES = (
	StatementBlock,
	IfStatement,
	WhileStatement,
	SwitchStatement,
	ForStatement,
	ForeachStatement,
	TryCatch,
	ClassDeclare,
	EnumStatement,
	LocalFunction,
	FunctionDeclare,
)

_STATEMENT_LIST_PARENTS = (Program, StatementBlock, SwitchCase, DefaultCase)
_STATEMENT_BODY_PARENTS = (
	IfStatement,
	WhileStatement,
	ForeachStatement,
	ForStatement,
	TryCatch,
	LocalFunction,
	FunctionDeclare,
	AnonymousFunction,
	FunctionTableSlot,
)
_STATEMENT_BODY_FIELDS = ("statement", "else_statement", "tryStatement")


def iter_statements(node: SquirrelNode) -> Iterator[Statement]:
	"""Yield all nodes in statement position, excluding for-loop header clauses."""
	if not dataclasses.is_dataclass(node):
		return

	if isinstance(node, _STATEMENT_LIST_PARENTS):
		last_idx = len(node.statements) - 1
		for i, stmt in enumerate(node.statements):
			if i < last_idx and isinstance(stmt, Statement):
				yield stmt
			yield from iter_statements(stmt)
		return

	for f in dataclasses.fields(node):
		if f.name in ("parent", "span"):
			continue
		val = getattr(node, f.name)
		is_body_field = isinstance(node, _STATEMENT_BODY_PARENTS) and f.name in _STATEMENT_BODY_FIELDS

		if isinstance(val, list):
			for item in val:
				if isinstance(item, SquirrelNode):
					yield from iter_statements(item)
		elif isinstance(val, SquirrelNode):
			if is_body_field and isinstance(val, Statement):
				yield val
			yield from iter_statements(val)


_UNARY_PREFIX_TYPES = (
	Lambda,
	CloneExpression,
	ResumeExpression,
	DeleteOperation,
	UnaryMinusOp,
	BitwiseNotOp,
	LogicalNotOp,
	TypeofOp,
	PreincrementOp,
	PredecrementOp,
)


def _rightmost_child(node: SquirrelNode) -> SquirrelNode | None:
	"""Return the rightmost syntactic child when a node has no closing delimiter."""
	if isinstance(node, (AnonymousFunction, FunctionDeclare)):
		return node.statement
	if isinstance(node, LocalVariable):
		return node.inits[-1].expression if node.inits else None
	if isinstance(node, (ReturnStatement, YieldStatement, ThrowStatement)):
		return node.expression
	if isinstance(node, IndexAssign):
		return node.expr
	if isinstance(node, TernaryOp):
		return node.else_expression
	if hasattr(node, "rhs"):
		return node.rhs
	if isinstance(node, _UNARY_PREFIX_TYPES):
		return node.expr
	return None


def has_semicolon(stmt: Statement) -> bool:
	"""Check whether stmt (or its greedy rightmost function body) has a trailing semicolon."""
	curr: SquirrelNode | None = stmt
	while curr is not None:
		if isinstance(curr, Statement) and curr.semi:
			return True
		curr = _rightmost_child(curr)
	return False


def requires_semicolon(stmt: Statement) -> bool:
	return not isinstance(stmt, EXEMPT_STATEMENT_TYPES)


def analyze_file(file_path: Path) -> list[Statement]:
	"""Parse a Squirrel file and return statements that are missing a semicolon."""
	with open(file_path, "r", encoding="utf-8") as f:
		tree = SquirrelAstVisitor.parse(f.read())

	return [
		stmt for stmt in iter_statements(tree)
		if requires_semicolon(stmt) and not has_semicolon(stmt)
	]


def iter_nut_files(targets: Iterable[Path]) -> Iterator[Path]:
	"""Recursively yield all .nut files from the given files or directories."""
	for target in targets:
		if target.is_file():
			if target.suffix == ".nut":
				yield target
		elif target.is_dir():
			yield from sorted(target.rglob("*.nut"))


def _analyze_one(file_path: Path) -> tuple[Path, list[tuple[int | str, int | str, str]], Optional[str]]:
	"""Worker helper that analyzes one file and returns (path, findings, error)."""
	try:
		missing = analyze_file(file_path)
		findings = [
			(
				stmt.span.start_line if stmt.span else "?",
				stmt.span.start_column if stmt.span else "?",
				type(stmt).__name__,
			)
			for stmt in missing
		]
		return file_path, findings, None
	except Exception as exc:
		return file_path, [], str(exc)


def main(targets: list[Path], max_workers: Optional[int] = None) -> int:
	start = time.perf_counter()
	files = list(iter_nut_files(targets))
	total_missing = 0
	total_errors = 0

	chunksize = max(1, min(32, len(files) // 32))
	with ProcessPoolExecutor(max_workers=max_workers) as executor:
		for file_path, findings, error in executor.map(_analyze_one, files, chunksize=chunksize):
			if error is not None:
				total_errors += 1
				print(f"[ERROR] {file_path}: {error}")
				continue

			if findings:
				lines = [
					f"{file_path}:{line}:{col}: missing semicolon on {node_type}"
					for line, col, node_type in findings
				]
				print("\n".join(lines))
				total_missing += len(findings)

	elapsed = time.perf_counter() - start
	print(f"Checked {len(files)} file(s) in {elapsed:.2f}s: {total_missing} missing semicolon(s), {total_errors} error(s)")
	return 1 if (total_missing or total_errors) else 0


if __name__ == "__main__":
	cli_targets = [Path(arg) for arg in sys.argv[1:]] if len(sys.argv) > 1 else TARGET_DIRS
	sys.exit(main(cli_targets))

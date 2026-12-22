import sys
import traceback

from .crawlers import Crawler

try:
	from antlr4 import CommonTokenStream, InputStream, ParseTreeWalker
	from antlr4.error.ErrorListener import ErrorListener
	from antlr4.tree.Tree import ParseTreeWalker
except ImportError:
	print("Missing dependencies! Run: pip install antlr4-python3-runtime")
	sys.exit(1)

class Antlr4Runner(object):
	@staticmethod
	def run(code: str, crawler: Crawler):
		try:
			return crawler.run(code)
		except Exception as e:
			print(f"Syntax error: {str(e)}")
			traceback.print_exc()
			return None

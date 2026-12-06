import json
import queue
import sys
import threading
import tkinter as tk
import traceback
from tkinter import ttk
from tkinter.scrolledtext import ScrolledText
from collections import Counter
from pathlib import Path
from spawnlist.spawnlist_crawler import SpawnListCrawler
from spawnlist.troop_factory import TroopFactory


ROOT_DIR = Path(__file__).resolve().parent.parent.parent

files = [
	ROOT_DIR / "mod_legends" / "hooks" / "config" / "spawnlist_bandits.nut",
	ROOT_DIR / "mod_legends" / "hooks" / "config" / "spawnlist_barbarians.nut",
	ROOT_DIR / "mod_legends" / "hooks" / "config" / "spawnlist_beasts.nut",
	ROOT_DIR / "mod_legends" / "hooks" / "config" / "spawnlist_goblins.nut",
	ROOT_DIR / "mod_legends" / "hooks" / "config" / "spawnlist_greenskin_invasion.nut",
	ROOT_DIR / "mod_legends" / "hooks" / "config" / "spawnlist_humans.nut",
	ROOT_DIR / "mod_legends" / "hooks" / "config" / "spawnlist_master.nut",
	ROOT_DIR / "mod_legends" / "hooks" / "config" / "spawnlist_nobles.nut",
	ROOT_DIR / "mod_legends" / "hooks" / "config" / "spawnlist_nomads.nut",
	ROOT_DIR / "mod_legends" / "hooks" / "config" / "spawnlist_orc.nut",
	ROOT_DIR / "mod_legends" / "hooks" / "config" / "spawnlist_southern.nut",
	ROOT_DIR / "mod_legends" / "hooks" / "config" / "spawnlist_undead.nut",
	ROOT_DIR / "mod_legends" / "hooks" / "config" / "spawnlist_undead_scourge.nut",
	ROOT_DIR / "mod_legends" / "hooks" / "config" / "spawnlist_zombies.nut",
	ROOT_DIR / "mod_legends" / "config" / "spawnlist_bandits.nut",
	ROOT_DIR / "mod_legends" / "config" / "spawnlist_beasts.nut",
	ROOT_DIR / "mod_legends" / "config" / "spawnlist_free_company.nut",
	ROOT_DIR / "mod_legends" / "config" / "spawnlist_manhunters.nut",
	ROOT_DIR / "mod_legends" / "config" / "spawnlist_nobles.nut",
	ROOT_DIR / "mod_legends" / "config" / "spawnlist_tournament.nut",
	ROOT_DIR / "mod_legends" / "config" / "spawnlist_undead.nut",
]

class App(tk.Tk):
	def __init__(self, files: list[Path]) -> None:
		super().__init__()
		self.data = dict()
		self.files = files
		self.title("Spawnlist Sim")
		self.geometry("720x720")
		self.minsize(380, 310)

		self._ui_queue: queue.Queue[tuple] = queue.Queue()
		self._worker: threading.Thread | None = None

		self.columnconfigure(1, weight=1)
		self.rowconfigure(3, weight=1)

		# dropdown + refresh button
		ttk.Label(self, text="Spawnlist:").grid(row=0, column=0, padx=(12, 6), pady=(12, 6), sticky="w")

		spawn_bar = ttk.Frame(self)
		spawn_bar.grid(row=0, column=1, padx=(0, 12), pady=(12, 6), sticky="ew")
		spawn_bar.columnconfigure(0, weight=1)

		keys = list(self.data.keys())
		self.mode_var = tk.StringVar(value=keys[0] if keys else "")
		self.dropdown = ttk.Combobox(
			spawn_bar,
			textvariable=self.mode_var,
			values=keys,
			state="readonly",
		)
		self.dropdown.grid(row=0, column=0, padx=(0, 6), sticky="ew")

		self.refresh_btn = ttk.Button(spawn_bar, text="↻", width=3, command=self.refresh_data)
		self.refresh_btn.grid(row=0, column=1)

		# resources edit
		ttk.Label(self, text="Resources:").grid(row=1, column=0, padx=(12, 6), pady=6, sticky="w")
		self.num_var = tk.StringVar(value="50, 100, 200, 333")
		self.num_entry = ttk.Entry(
			self,
			textvariable=self.num_var,
			validate="key",
			validatecommand=(self.register(self._validate_int_list), "%P"),
		)
		self.num_entry.grid(row=1, column=1, padx=(0, 12), pady=6, sticky="ew")

		# Runs edit
		ttk.Label(self, text="Runs:").grid(row=2, column=0, padx=(12, 6), pady=6, sticky="w")
		vcmd_int = (self.register(self._validate_positive_int), "%P")
		self.runs_var = tk.StringVar(value="10000")
		self.runs_entry = ttk.Entry(
			self,
			textvariable=self.runs_var,
			validate="key",
			validatecommand=vcmd_int,
		)
		self.runs_entry.grid(row=2, column=1, padx=(0, 12), pady=6, sticky="ew")

		# read-only box
		self.results_box = ScrolledText(self, wrap="word", height=10, state="disabled")
		self.results_box.grid(row=3, column=0, columnspan=2, padx=12, pady=6, sticky="nsew")

		# progress bar + buttons at the bottom
		bottom_bar = ttk.Frame(self)
		bottom_bar.grid(row=4, column=0, columnspan=2, padx=12, pady=(4, 12), sticky="ew")
		bottom_bar.columnconfigure(0, weight=1)

		self.progress = ttk.Progressbar(bottom_bar, mode="determinate", maximum=100)
		self.progress.grid(row=0, column=0, padx=(0, 12), sticky="ew")

		self.clear_btn = ttk.Button(bottom_bar, text="Clear", command=self.clear_results)
		self.clear_btn.grid(row=0, column=1, padx=(0, 8))

		self.run_btn = ttk.Button(bottom_bar, text="Run", command=self.run_action)
		self.run_btn.grid(row=0, column=2)

		self.after(50, self._poll_queue)
		if not self.data:
			self.after_idle(self.refresh_data)

	@staticmethod
	def _validate_positive_int(proposed: str) -> bool:
		return proposed == "" or proposed.isdigit()

	@staticmethod
	def _validate_int_list(proposed: str) -> bool:
		if proposed == "":
			return True
		for part in proposed.split(","):
			token = part.strip()
			if token == "" or token == "-":
				continue
			if token.startswith("-"):
				token = token[1:]
			if not token.isdigit():
				return False
		return True

	@staticmethod
	def _parse_int_list(raw: str) -> list[int]:
		values: list[int] = []
		for part in raw.split(","):
			token = part.strip()
			if token:
				values.append(int(token))
		return values

	def set_results(self, text: str, append: bool = False) -> None:
		self.results_box.config(state="normal")
		if not append:
			self.results_box.delete("1.0", "end")
		self.results_box.insert("end", text)
		self.results_box.see("end")
		self.results_box.config(state="disabled")

	def clear_results(self) -> None:
		self.set_results("", append=False)

	def _set_running(self, running: bool) -> None:
		state = "disabled" if running else "normal"
		self.run_btn.config(state=state)
		self.clear_btn.config(state=state)
		self.refresh_btn.config(state=state)
		self.num_entry.config(state=state)
		self.runs_entry.config(state=state)
		self.dropdown.config(state="disabled" if running else "readonly")

	def refresh_data(self) -> None:
		if self._worker and self._worker.is_alive():
			return

		self.clear_results()
		self.progress.config(mode="indeterminate")
		self.progress.start(10)
		self._set_running(True)

		self._worker = threading.Thread(
			target=self._refresh_worker,
			args=(self.files,),
			daemon=True,
		)
		self._worker.start()

	def _refresh_worker(self, files) -> None:
		try:
			crawled = []
			for file in files:
				code = SpawnListCrawler.get_content(file)
				crawled.extend(SpawnListCrawler().run(code))

			new_data = {item.const: item for item in crawled}
			self._ui_queue.put(("refreshed", new_data))
		except Exception as exc:
			self._ui_queue.put(("error", f"refresh error: {exc}\n"))

	def run_action(self) -> None:
		if self._worker and self._worker.is_alive():
			return

		self.clear_results()

		template = self.data.get(self.mode_var.get(), None)
		if template is None:
			self.set_results("no template found, aborting\n", append=True)
			return

		runs_raw = self.runs_var.get().strip()
		runs = int(runs_raw) if runs_raw else 10_000
		if runs <= 0:
			self.set_results("runs must be greater than 0\n", append=True)
			return

		resources = self._parse_int_list(self.num_var.get())
		if not resources:
			self.set_results("enter at least one resource value\n", append=True)
			return

		self.progress.config(mode="determinate", maximum=len(resources) * runs, value=0)
		self._set_running(True)

		self._worker = threading.Thread(
			target=self._run_worker,
			args=(template, resources, runs),
			daemon=True,
		)
		self._worker.start()

	def _run_worker(self, template, resources: list[int], runs: int) -> None:
		try:
			step = max(1, (len(resources) * runs) // 200)
			completed = 0
			chunks: list[str] = []

			for resource in resources:
				totals = Counter()
				maxes = Counter()
				for i in range(runs):
					party = TroopFactory.buildDynamicTroopList(template, resource)
					# uncomment below for detailed party composition
					# chunks.append(f"party (res={resource}, pass={i}): " + json.dumps({item.type: item.num for item in party}, indent=2))
					for item in party:
						totals[item.type] += item.num
						maxes[item.type] = max(maxes[item.type], item.num)

					completed += 1
					if completed % step == 0 or completed == len(resources) * runs:
						self._ui_queue.put(("progress", completed))

				avg_party = {troop_type: round(total / runs, 2) for troop_type, total in totals.items()}
				chunks.append(f"party (res={resource}): " + json.dumps(avg_party, indent=2))
				max_party = {troop_type: total for troop_type, total in maxes.items()}
				chunks.append(f"max (res={resource}): " + json.dumps(max_party, indent=2))

			self._ui_queue.put(("done", "\n\n".join(chunks) + "\n\n"))
		except Exception as exc:
			traceback.print_exc()
			self._ui_queue.put(("error", f"error: {exc}\n"))

	def _poll_queue(self) -> None:
		while not self._ui_queue.empty():
			msg_type, payload = self._ui_queue.get_nowait()
			if msg_type == "progress":
				self.progress["value"] = payload
			elif msg_type == "refreshed":
				self.progress.stop()
				self.progress.config(mode="determinate", value=0)
				self.data = payload
				keys = sorted(list(self.data.keys()))
				self.dropdown["values"] = keys
				current = self.mode_var.get()
				if current not in self.data:
					self.mode_var.set(keys[0] if keys else "")
				self.set_results(f"Loaded {len(keys)} spawnlists.\n", append=True)
				self._set_running(False)
			elif msg_type == "done":
				self.progress["value"] = self.progress["maximum"]
				self.set_results(payload, append=True)
				self._set_running(False)
			elif msg_type == "error":
				self.progress.stop()
				self.progress.config(mode="determinate", value=0)
				self.set_results(payload, append=True)
				self._set_running(False)

		self.after(50, self._poll_queue)

if __name__ == "__main__":
	App(files).mainloop()

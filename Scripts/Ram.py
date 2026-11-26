import tkinter as tk
from tkinter import ttk


def get_memory():
    values = {}
    with open("/proc/meminfo", encoding="utf-8") as memory_info:
        for line in memory_info:
            name, value = line.split(":", 1)
            values[name] = int(value.strip().split()[0]) * 1024

    total = values["MemTotal"]
    available = values.get("MemAvailable", values["MemFree"])
    used = total - available
    percent = used / total * 100 if total else 0
    return used, total, percent


def refresh():
    used, total, percent = get_memory()
    used_gb = used / (1024 ** 3)
    total_gb = total / (1024 ** 3)

    label.config(text=f"RAM: {used_gb:.1f} / {total_gb:.1f} GB ({percent:.0f}%)")
    bar["value"] = percent

    window.after(1000, refresh)


window = tk.Tk()
window.title("RAM")
window.attributes("-topmost", True)
window.resizable(False, False)

label = ttk.Label(window, padding=8)
label.pack()

bar = ttk.Progressbar(window, length=180, maximum=100)
bar.pack(padx=8, pady=(0, 8))

refresh()
window.mainloop()
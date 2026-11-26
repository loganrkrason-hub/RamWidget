# RAM Widget

A small Linux RAM monitor built with Quickshell and QML. It displays used and total system memory, the usage percentage, and a progress bar.

## Requirements

- Linux with `/proc/meminfo`
- Quickshell 0.3.2 or newer

The widget uses Quickshell's built-in `FileView` to read `/proc/meminfo` once per second. It does not need Python, `psutil`, or a GPU-specific utility.

## Run

From the project directory:

```sh
qs -p "$PWD/RamWidget.qml"
```

Quickshell opens the widget in the top-right corner. Stop it with `Ctrl+C` in the terminal where it was launched.

## Use In An Existing Quickshell Config

`RamWidget.qml` is a standalone `PanelWindow`. To show RAM inside an existing bar instead, put the memory-reading properties, `FileView`, and refresh `Timer` in the existing `ShellRoot`, then add a compact `Text` element to the bar. A full-size `PanelWindow` should not be nested inside another panel.

## Python Prototype

`Scripts/Ram.py` is an optional standalone Tkinter version. It reads the same Linux memory information and does not use third-party Python packages. The Quickshell widget does not depend on it.

## License

No license has been selected yet. Add a license before publishing if you want to grant others permission to reuse, modify, or redistribute the project.
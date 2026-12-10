<p align="center">
    <img width=200px height=200px src="lancet/icons/logo.png" alt="Project logo">
</p>

<p align="center">OCR application for reading manga in Japanese, made for AJATTers🇯🇵</p>

# Lancet

[![PyPi](https://img.shields.io/pypi/v/ajt-lancet?style=for-the-badge)](https://pypi.org/project/ajt-lancet/)
[![Chat](https://img.shields.io/badge/chat-join-green?style=for-the-badge&logo=Telegram&logoColor=green)](https://ajatt.top/blog/join-our-community.html)
[![Support](https://img.shields.io/badge/support-developer-orange?style=for-the-badge&logo=Patreon&logoColor=orange)](https://ajatt.top/blog/donating-to-tatsumoto.html)

Lancet is an OCR application for [reading manga in Japanese](https://ajatt.top/blog/mining-from-manga.html).
It uses PyTorch models to recognize Japanese text in images.
Lancet works best with [Goldendict-ng](https://xiaoyifang.github.io/goldendict-ng/)
or [Rikaitan](https://rikaitan.ajatt.top/).

https://github.com/user-attachments/assets/8859adac-1bd8-435a-9c81-945f875dc205

## User Guide

Prerequisites:

- [Goldendict](https://ajatt.top/blog/setting-up-goldendict.html) for looking up words in Japanese dictionaries.
- [nsxiv](https://wiki.archlinux.org/title/Sxiv) for reading manga.
- Recommended:
  [i3wm](https://i3wm.org/),
  [dwm](https://dwm.suckless.org/),
  or any X11-based WM or DE (i.e. [not Wayland](#wayland-support)).

Launch `Goldendict`, then open a manga folder in `nsxiv`.
Start `Lancet` and wait for the OCR model to load.
Press the OCR shortcut (default `Alt+O`) to show the snipping window,
then drag and hold the mouse to perform OCR.

Lancet adds an icon to the system tray.
Right‑click the icon to access actions, including Preferences,
where you can change the OCR shortcut.

### Anki screenshots

Lancet can attach a selected screen region to the `Image` field
of the newest Anki note added within the last day.
This replaces a separate screenshot utility for image-card creation.

1. Install and enable [AnkiConnect](https://ankiweb.net/shared/info/2055492159),
   then launch Anki.
2. Create or add the target note.
3. Press `Alt+I` (the default shortcut),
   choose the screen region, and Lancet appends the image to that note's `Image` field.

   Finish active Browser edits before attaching an image.
   AnkiConnect cannot synchronously confirm that the Browser has saved pending editor changes.

Preferences has an **Anki** tab with the AnkiConnect URL, optional API key,
target field, maximum image width/height, quality, and output format.
The shortcut can be changed on the **Main** tab with Lancet's other shortcuts.
Width and height are maximum bounds.
`0` leaves an axis unconstrained, and images are never enlarged.
The API key is masked in Preferences
but stored in Lancet's plaintext JSON configuration file.
On POSIX systems, Lancet writes that file with owner-only permissions.
Literal `localhost` and numeric loopback AnkiConnect endpoints
bypass `HTTP_PROXY` and `HTTPS_PROXY`.
Custom remote endpoints retain normal proxy behavior.
The field separator controls the HTML placed before each appended image.
It defaults to `<br>` and may be empty.

### Executable overrides

"Preferences" > "Advanced" lets you set the GoldenDict executable.
Leave it empty to use automatic discovery through your system `PATH`.

## Installation

### All operating systems

Install via [pipx](https://pipx.pypa.io/stable/) from [pypi](https://pypi.org/project/ajt-lancet/).
Python 3.14 or newer is required.

```bash
pipx install ajt-lancet
```

The `lancet` executable will be available in your `$PATH`.

> [!NOTE]
> On [Windows-like systems](https://reactos.org/),
> you may need to add the folder containing the `lancet` executable to your `$PATH` manually.

> [!NOTE]
> If you don't have the required python version, install it first with [hatch](https://github.com/pypa/hatch).
>
> ```
> hatch python install 3.14
> pipx install ajt-lancet --python ~/.local/share/hatch/pythons/3.14/python/bin/python
> ```

### Windows-like operating systems

Download [lancet-windows.exe](https://github.com/Ajatt-Tools/lancet/releases/latest/download/lancet-windows.exe).

### GNU/Linux

Download [lancet-gnulinux](https://github.com/Ajatt-Tools/lancet/releases/latest/download/lancet-gnulinux).

### System Requirements

Lancet depends on large Python libraries.
`pipx` installs everything in an isolated location (`~/.local/share/pipx`)
so you can cleanly uninstall with `pipx uninstall` later.
The PyTorch models are downloaded from HuggingFace and saved to `~/.cache/huggingface`.

- Disk space: ~8 GiB (PyTorch and dependencies)
- RAM: at least 2 GiB

### Wayland support

[Wayland](https://stoppromotingwayland.netlify.app/) support has been tested on
[Sway](https://wiki.archlinux.org/title/Sway) 1.11.
Wayland support is incomplete.
It works best on Hyprland and Sway, but on other compositors
you may face issues if you have multiple monitors.
🙏 Please suggest improvements via pull requests on GitHub.

### Upgrading

Running [pipx upgrade](https://pipx.pypa.io/stable/docs/#pipx-upgrade)
upgrades lancet to the latest version.

```
pipx upgrade ajt-lancet
```

Running [pipx upgrade-all](https://pipx.pypa.io/stable/docs/#pipx-upgrade-al)
upgrades all packages installed with `pipx`.

```
pipx upgrade-all
```

### Development Setup

Since [Ajatt-Tools](https://github.com/Ajatt-Tools) is a distributed effort, we **highly welcome new contributors**!
Install the project in development mode to easily test and commit your changes using `hatch`.

- Clone the repo.
- Install [hatch](https://github.com/pypa/hatch):

  ```
  pipx install hatch
  pipx upgrade hatch
  ```
- CD into the repo and run:

  ```
  hatch shell
  ```
- Inside the hatch shell run:

  ```
  pip install -e .
  ```
- To run the app, run:

  ```
  hatch run lancet
  ```

Format Python code with `hatch check fmt --fix`.
Use `hatch check fmt` to check formatting without changing files,
and `hatch check code` to run Flake8.

Try these libre code editors with [python](https://wiki.archlinux.org/title/Python) support:

- [pycharm-community-edition](https://archlinux.org/packages/?name=pycharm-community-edition)
- [vscodium](https://aur.archlinux.org/packages/vscodium)

## Autostart

Add the `lancet` command to your autostart so Lancet launches at login.

Here's an example for [i3wm](https://i3wm.org/):

```
exec --no-startup-id lancet
```

## System keyboard shortcuts

On some setups (like Wayland),
applications can't register global keyboard shortcuts,
so Lancet's shortcuts won't work.
You can define shortcuts in your Wayland compositor instead.

Below is an example for [Sway](https://wiki.archlinux.org/title/Sway).
Add the following to your `~/.config/sway/config`:
The example also works for `i3wm` (`~/.config/i3/config`).

```
# Run OCR
bindsym --release $mod+o          exec lancet ocr
# Run OCR with the speech-bubble detector
bindsym --release $mod+Shift+o    exec lancet ocr --detect
# Take a screenshot
bindsym --release $mod+Print      exec lancet screenshot
# Attach a selected screen region to the most recently added Anki note.
bindsym --release $mod+i          exec lancet screenshot --add-to-anki
```

## Announcements

1) [Sunsetting Transformers OCR](https://freesoftwareextremist.com/notice/B42ECp5gcevZYQMm1I)
2) [Meet Lancet](https://freesoftwareextremist.com/notice/B43M1aarAzLKCK3n0K)

# downloads-organizer

Sort a messy Downloads folder into Images, Videos, Documents, Archives, Installers... Preview first, never overwrites.

Sorts every file in a folder (your Downloads by default) into subfolders by type: Images, Videos, Audio, Documents, Archives, Installers, Code and Other. It previews what it would do and only moves files when you add `--apply`.

## Usage

```
organize                        # preview your Downloads folder
organize --apply
organize "D:\Desktop junk" --apply
```

## Notes

- Name clashes get " (2)", " (3)" and so on. Nothing is ever overwritten.
- Folders are left alone, only loose files are moved.
- Schedule it weekly with Task Scheduler if your Downloads gets out of hand.

## Install

Download `organize.cmd` (or clone the repo) and run it from a terminal. Put it in a folder that is on your PATH to call it from anywhere. Windows 10 and 11, nothing else to install.

---

Part of a set of small Windows tools. More on [my profile](https://github.com/VwcDev). MIT licensed.

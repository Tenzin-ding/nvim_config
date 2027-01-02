## Things I want in my neovim-config

- Show multicursors before search highlight (bug in neovim).
- LSP stuff (jump to defenition, visually select in function, etc)
- Swap places with last yanked item (visual mode only)
- ALT-HJKL to work on visual and visual-block. (use vim.fn.mode())
- Shotcut to jump up or down to the last continues character. See [example](#e1)
- Markdown interpreter (plugin).
- Standard flow of write a commit message (show diff while writing or easy switch, editing and committing)
- Make the copy-paste (<M-'>) work correctly for multicursor.

### Inspired by Tsoding

- ALT-N and ALT-P multicursor stuff.
- Jump to file places when doing grep or compiler error.
- Directory listing editing (renaming, deleting, moving, making files and directories) maybe even with ls -l output and editing permissions.

### Maybe, not sure

- Harpoon/Telescope to fuzzy find and edit files
- Maybe a shortcut to swap camelCase with snake_case or smth
- Add email stuff. Inspired by [this video](https://www.youtube.com/watch?v=argCIyERhyc)

## Examples

<a name="e1">Example 1:</a>
```text
Some text code stuff
Some text █ode stuff
Some text code stuff
Some text code stuff
some if
Some other code stuff

Some more code here
Some more code here
```

The motion downwards would jump to:

```text
Some text code stuff
Some text code stuff
Some text code stuff
Some text █ode stuff
some if
Some other code stuff

Some more code here
Some more code here
```

## Things I want in my neovim-config

- [ ] ALT-N and ALT-P multicursor stuff, the kind Tsoding has.
- [ ] LSP control (jump to defenition, visually select in function, etc)
- [ ] Directory listing editing (renaming, deleting, moving, making files and directories) maybe even with ls -l output and editing permissions.
- [ ] Jump to file places when doing grep or compiler error.
- [ ] Swap places with last yanked item
- [ ] ALT-HJKL to work on visual and visual-block.
- [ ] Shotcut to jump up or down to the last continues character. See [example](#e1)
- [ ] Markdown interpreter.

### Maybe, not sure

- [ ] Harpoon/Telescope to fuzzy find and edit files
- [ ] Remove fork history from git repository

## Examples

<a name="e1">Example 1:</a>
```text
Some text code stuff
Some text █ode stuff
Some text code stuff
Some text code stuff

Some other code stuff
```

The motion downwards would jump to:

```text
Some text code stuff
Some text code stuff
Some text code stuff
Some text █ode stuff

Some other code stuff
```

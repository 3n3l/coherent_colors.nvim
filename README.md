# Coherent Colors
Tired of looking at a ???

## Installation
You can just copy the contents you like from `after/queries` to your own `nvim/after/queries` folder or load this with your favorite package manager.

[lazy.nvim](https://github.com/folke/lazy.nvim):
```lua
    { "3n3l/coherent_colors.nvim", priority = 1000 }
```

## Usage
This plugin uses [Tree-sitter](https://tree-sitter.github.io/tree-sitter/) to create new capture labels `@foo` that neovim (or you color scheme) can then set via
```lua
    vim.api.nvim_set_hl(0, "@foo", { fg = ..., bg = ..., style = {...} })
```

These capture labels are available by all color schemes, but are only applied when you set the corresponding highlight group.
Available highlight groups are:
```lua
    "@cc_variable.definition"           -- variable assignments, e.g. foo in `foo = 22` or `foo += 20`
    "@cc_variable.member.definition"    -- member variable assignments, e.g. foo in `self.foo = 44` or `self.foo -= 2`
    "@cc_class.definition"              -- class definitions, e.g. Foo in `class Foo(...)`
    "@cc_decorator"                     -- decorators, e.g. @foo.bar in `@foo.bar`
```

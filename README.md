# no-elem.yazi

A [Yazi](https://github.com/sxyazi/yazi) plugin to dynamically toggle UI elements (header and status bar) on and off, or hide them by default on startup.

<img width="1920" height="1080" alt="no-elem" src="https://github.com/user-attachments/assets/3971cb11-b2aa-4f91-827f-83353c6ea22e" />

## Requirements

- Yazi >= 26.9.1

## Installation

Install via `ya pkg`:

```sh
ya pkg add yuruyurau/no-elem.yazi
```

## Configuration

### Initial State (`init.lua`)

Optional. If you want to hide specific elements by default on startup, add the following to your `~/.config/yazi/init.lua`:

```lua
require("no-elem"):setup({
  header = true, -- Hide header on startup (default: false)
  status = true, -- Hide status bar on startup (default: false)
})
```

### Keybindings (`keymap.toml`)

Add keybindings to your `~/.config/yazi/keymap.toml` to toggle elements on the fly:

```toml
[[mgr.prepend_keymap]]
on   = "E"
run  = "plugin no-elem -- all"
desc = "Toggle all UI elements (Header & Status bar)"

[[mgr.prepend_keymap]]
on   = [ "u", "h" ]
run  = "plugin no-elem -- header"
desc = "Toggle header"

[[mgr.prepend_keymap]]
on   = [ "u", "s" ]
run  = "plugin no-elem -- status"
desc = "Toggle status bar"
```

_Note: Running `plugin no-elem` without arguments defaults to toggling `all`._

## Acknowledgements

Inspired by [no-status.yazi](https://github.com/yazi-rs/plugins/tree/main/no-status.yazi) and community implementations of [no-header.yazi](https://github.com/aintnodev/no-header.yazi).

## License

[MIT](LICENSE)

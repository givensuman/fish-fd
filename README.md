![fish-fd logo](./assets/logo.png)

# fish-fd

## Installation

Install with [fisher](https://github.com/jorgebucaran/fisher):

```fish
fisher install givensuman/fish-fd
```

## Usage

In interactive shells, `find` is replaced with `fd`. Use `rfind` to run the original `find`. Scripts and other non-interactive shells are not affected. Note that `fd` does not accept the same arguments as `find`.

| Command | Runs | Description |
| --- | --- | --- |
| `fda` | `fd --no-ignore` | Find all files |
| `fdd` | `fd --type d` | Find directories only |
| `fde` | `fd --extension` | Find files by extension |
| `fdf` | `fd --type f` | Find regular files only |
| `fdx` | `fd --type x` | Find executable files only |

## Configuration

| Variable | Description | Default |
| --- | --- | --- |
| `fd_params` | Options for every `fd` call | `--hidden --follow --exclude .git` |

## Requirements

Just requires [fd](https://github.com/sharkdp/fd)!

## License

[MIT](./LICENSE)

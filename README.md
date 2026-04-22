# qcp

`qcp` creates an independent Git copy of the current repository.

## Behavior

- works from anywhere inside a Git repo
- defaults to `main` (or `origin/main` if local `main` is missing)
- supports other branches/refs via a flag
- creates a full independent Git repo copy, so the new directory is still a Git repo
- does not create a worktree or otherwise link the repo metadata to the source repo
- checks out the selected branch when possible, otherwise uses a detached `HEAD`
- creates a new repo named `<repo>-<random-hash>`
- prints a shell-safe `cd` command instead of auto-opening the folder

## Install

Add `bin/` to your `PATH`:

```zsh
export PATH="/Users/roman.judeszko/git/qcp/bin:$PATH"
```

## Usage

```bash
eval "$(qcp)"
eval "$(qcp --branch feature)"
eval "$(qcp --ref v1.2.3)"
eval "$(qcp --base-dir /tmp/quick-copies)"

# if you only want the path
qcp --print-path
```

## Configuration

Base directory precedence:

1. `--base-dir DIR`
2. `QCP_DEST_DIR`
3. `git config --global qcp.destDir`
4. `~/git/quick-copies`

## Notes

- `qcp` prints a shell-safe `cd` command to stdout by default
- use `qcp --print-path` if you only want the destination path

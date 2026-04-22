# qcp

`qcp` copies the current Git repository into a clean directory snapshot.

## Behavior

- works from anywhere inside a Git repo
- defaults to `main` (or `origin/main` if local `main` is missing)
- supports other branches/refs via a flag
- copies tracked files only via `git archive`
- does **not** include `.git`
- creates a new copy named `<repo>-<random-hash>`
- auto-opens the copied folder after creation

## Install

Add `bin/` to your `PATH`:

```zsh
export PATH="/Users/roman.judeszko/git/qcp/bin:$PATH"
```

## Usage

```bash
qcp
qcp --branch feature
qcp --ref v1.2.3
qcp --base-dir /tmp/quick-copies
```

## Configuration

Base directory precedence:

1. `--base-dir DIR`
2. `QCP_DEST_DIR`
3. `git config --global qcp.destDir`
4. `~/git/quick-copies`

## Notes

- `qcp` prints the destination path to stdout
- for tests/non-mac automation you can override the opener with `QCP_OPEN_CMD=true`

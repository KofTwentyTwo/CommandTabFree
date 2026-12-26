# CommandTabFree

Level: Installed by others

Read [AGENTS.project.md](AGENTS.project.md) before starting. The project rules there apply to every agent.

Use `KofTwentyTwo/standards` on `main` at `~/.local/share/standards`. For a fresh copy, run `git clone --depth 1 --branch main git@git.kof22.com:KofTwentyTwo/standards.git ../kof-standards` in bash.
Read `CORE.md`, `practice/agents.md`, `code/README.md` and `practice/changes.md`. For the files you change, see `code/python.md`, `code/shell.md`, `code/swift.md`, `code/typescript.md`.

## Commands

On macOS, run the build commands printed by the second line.

```bash
npm ci && npm run format:check
cat ai/build.sh
```

## Map

`src/` holds the macOS switcher. `scripts/` handles generation and release tasks.

## Traps

Preserve signing and bundle identities so existing keychain items stay accessible. Keep notarization separate from builds.

## Differences

The forge names `master` as the default branch. Use it as the base for new work unless the project specifies a different target.

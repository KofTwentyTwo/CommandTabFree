# CommandTabFree

Level: Everything

Use `KofTwentyTwo/standards` on `main` at `~/.local/share/standards`. For a fresh copy, run `git clone --depth 1 --branch main git@git.kof22.com:KofTwentyTwo/standards.git ../kof-standards` in bash.
Read `CORE.md`, `practice/agents.md`, `code/README.md` and `practice/changes.md`. For the files you change, see `practice/writing.md`.

## Commands

```bash
xmllint --noout appcast.xml
```

## Map

`appcast.xml` is the update feed. This branch has no application project.

## Traps

Check the feed offline. A feed edit can redirect downloads, so preserve version, signature and URL associations.

## Differences

The forge names `master` as the default branch. Use it as the base for new work unless the project specifies a different target.

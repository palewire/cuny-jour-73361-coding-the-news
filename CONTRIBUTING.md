# Contributing

Clone the repository and move into the directory. Use the Node version in `.nvmrc`.

```sh
make bootstrap
```

Start the development server.

```sh
make serve
```

Run the checks (type check and lint).

```sh
make check
```

The browser tests need Chromium. Install it once, including the Linux system libraries it depends on. CI does the same.

```sh
npx playwright install chromium --with-deps
```

Run the full suite before opening a pull request. It checks, builds the site and runs the browser tests.

```sh
make verify
```

A git hook (husky and lint-staged) formats staged files in `src/` when you commit.

Editorial content lives in `src/content/`. See [AGENTS.md](AGENTS.md) for conventions.

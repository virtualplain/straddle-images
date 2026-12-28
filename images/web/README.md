# virtualplain/straddle-web

[`straddle-base`](../base/README.md) for web projects and their browser tests:

- Node.js 26, `npm` and `pnpm`
- Python 3.13 from Debian, and `uv`
- PostgreSQL 18, from the package source of the PostgreSQL project
- Valkey, which works in place of Redis. `redis-server` and `redis-cli` start it.
- Playwright with Chromium

No server starts with the microVM. Start what you need:

```sh
start-postgres                  # postgresql://postgres@localhost:5432/postgres, with no password
redis-server --daemonize yes    # localhost:6379
```

`start-postgres stop` stops PostgreSQL. Its data is in `~/.local/share/postgres`.

If your project uses another version of Playwright, run `npx playwright install chromium` one time.

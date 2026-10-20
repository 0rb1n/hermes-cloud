# Hermes Agent on GitHub Codespaces

This repo is pre-configured so you can run **Hermes Agent** 24/7 on a free GitHub Codespace.

## How to start (mobile-friendly)

1. Open this repo on GitHub: https://github.com/0rb1n/hermes-cloud
2. Tap the green **Code** button → **Codespaces** tab → **Create codespace on main**
3. Wait 1–2 minutes while the container builds and Hermes installs automatically.
4. When the terminal appears, run:

```bash
hermes setup --portal
```

(Login with your Nous account or paste your own API keys)

5. Keep it alive forever:

```bash
tmux
hermes start
```

- Detach: `Ctrl + B` then `d`
- Come back later: `tmux attach`

That’s it. Hermes stays running even if you close the browser or lock your phone.

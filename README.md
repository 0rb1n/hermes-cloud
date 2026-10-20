# Hermes Agent on GitHub Codespaces

This repo is pre-configured so you can run **Hermes Agent** 24/7 on a free GitHub Codespace using **GitHub Copilot** (Student Pack) as the brain.

## How to start (mobile-friendly)

1. Open this repo: https://github.com/0rb1n/hermes-cloud
2. Tap green **Code** → **Codespaces** → **Create codespace on main**
3. Wait 1–2 minutes (Hermes installs + Copilot config is ready)

4. When the terminal appears, run:

```bash
hermes model
```

Select **GitHub Copilot** and complete the short login (device code or token).  
Your free Student Pack Copilot allowance will be used.

5. Start it permanently:

```bash
tmux
hermes start
```

- Detach: `Ctrl + B` then `d`
- Come back later: `tmux attach`

Done. Hermes now uses your free GitHub Copilot as its brain.

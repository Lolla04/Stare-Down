# STARE DOWN

STARE DOWN is a browser-based focus game that tracks eye gaze in real time and measures how long you can keep your attention locked in.

## Features

- Real-time eye tracking with WebGazer
- Calibration flow before gameplay
- Session scoring with Supabase leaderboard support
- Single-page static app (`index.html`)

## Run Locally

Because camera access requires a served page (not `file://`), run a local server:

```bash
./start.sh
```

This opens:

- `http://localhost:8765/index.html`

If needed, you can also run:

```bash
python3 -m http.server 8765
```

Then open `http://localhost:8765/index.html`.

## Supabase Setup

Create a table named `scores` with:

- `id` (int8, primary key, auto-increment)
- `seconds` (float8)
- `tier` (text)
- `created_at` (timestamptz, default `now()`)

Enable RLS and allow `anon` role to:

- `INSERT`
- `SELECT`

Then update Supabase credentials in `index.html`.

## Deploy to Vercel

This project is static and deploys directly from the repo root.

- Framework preset: `Other`
- Build command: *(leave empty)*
- Output directory: *(leave empty)*

Vercel will serve `index.html` as the entrypoint.

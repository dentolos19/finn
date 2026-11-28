# Agent Instructions

Finn is a retirement and financial literacy chatbot for Singapore, built as a hacksingapore 2024 entry. It pairs a mobile-first chat app with a Python speech and intent service.

## Commands

Run every command from the repository root.

- `just setup`: Install all dependencies. On Windows, also download FFmpeg into `src/mods/ffmpeg` with [`setup.ps1`](setup.ps1).
- `just install`: Install dependencies for the app with Bun and for the server with uv.
- `just start`: Run the app development server on port 3000.
- `just serve`: Run the speech service on port 5000.
- `just build`: Build the app.
- `just check`: Lint, format, and type check the app with Bun, and the server with Ruff and ty.

## Stack

Next.js 14 (App Router) with Material UI 5, Framer Motion, and `next-pwa` in [`src/app`](src/app); a FastAPI speech service with Whisper, plus Flask intent inference and Transformers training scripts, in [`src/server`](src/server).

## Rules

- The app calls the speech service at `http://localhost:5000`, set in [`src/app/src/interface.ts`](src/app/src/interface.ts).
- Guided conversation steps live in [`src/app/src/data/storyboard.json`](src/app/src/data/storyboard.json).
- Intent training data lives in `src/server/nlp/intents*.json`.

## Documentation

- [Product Specifications](PRODUCT.md)
- [Design System](DESIGN.md)
- [Documentation Guidelines](docs/README.md)
- [Intent Model](docs/guides/intent-model.md)

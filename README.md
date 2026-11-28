<img alt="Finn" src="banner.png">

---

Finn is a mobile-first chatbot prototype that helps people in Singapore understand retirement and personal finance topics, such as CPF withdrawals, investment returns, and inflation. It was built for hacksingapore 2024 with older users in mind, so it supports voice input and reads its replies aloud.

The repository holds a Next.js chat app in [`src/app`](src/app) and a Python speech and intent service in [`src/server`](src/server).

## Features

- **Topic Picker**: Cards for CPF Withdrawal, Investment Return, Retire Gracefully, and Inflation.
- **Guided Conversation**: Scripted questions with reply chips, driven by a storyboard file.
- **Voice Input**: Browser recordings transcribed by the speech service with Whisper.
- **Spoken Replies**: Messages read aloud with the browser's speech synthesis.
- **Installable App**: A web manifest and service worker for installing it as a PWA.
- **Intent Model**: BERT fine-tuning and inference scripts for classifying retirement and savings intents.

## Tech Stack

- [Next.js](https://nextjs.org) with [React](https://react.dev) for the App Router chat app.
- [Material UI](https://mui.com/material-ui/) and [Framer Motion](https://motion.dev) for the interface and animations.
- [FastAPI](https://fastapi.tiangolo.com) with [Whisper](https://github.com/openai/whisper) for the speech service.
- [Transformers](https://huggingface.co/docs/transformers) and [Flask](https://flask.palletsprojects.com) for intent training and inference.
- [Bun](https://bun.sh) for app packages, linting, formatting, and type checking.
- [uv](https://docs.astral.sh/uv), [Ruff](https://docs.astral.sh/ruff), and [ty](https://docs.astral.sh/ty) for the server environment, linting, and type checking.

## Getting Started

### Prerequisites

- [Bun](https://bun.sh) 1.4 or newer
- [uv](https://docs.astral.sh/uv)
- [Just](https://just.systems)
- [PowerShell](https://learn.microsoft.com/powershell/) on Windows, for downloading FFmpeg

### Setup

1. Run `just setup` to install the app and server dependencies. On Windows, it also downloads FFmpeg into `src/mods/ffmpeg`.

   ```sh
   just setup
   ```

2. Run `just start` and open http://localhost:3000.

   ```sh
   just start
   ```

3. Run `just serve` in another terminal to start the speech service on port 5000. Transcription needs the Windows FFmpeg build.

   ```sh
   just serve
   ```

## Documentation

- [Agent Instructions](AGENTS.md)
- [Product Specifications](PRODUCT.md)
- [Design System](DESIGN.md)
- [Documentation Guidelines](docs/README.md)
- [Intent Model](docs/guides/intent-model.md)

## License

Licensed under the [MIT License](LICENSE).

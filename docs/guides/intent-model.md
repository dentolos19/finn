# Intent Model

The intent model is trained and served with Docker Compose from [`src/server/compose.yml`](../../src/server/compose.yml). Run these commands from `src/server`.

## Train and Serve

```sh
docker compose up train-container inference-container
```

- `train-container` fine-tunes `bert-base-uncased` on `nlp/intents*.json` and writes the model to `nlp/trained_model`.
- `inference-container` loads `nlp/trained_model` and serves `POST /predict` on port 5000.

## Speech Containers

- `transcribe-container` runs [`transcribe.py`](../../src/server/transcribe.py).
- `realtime-container` runs [`realtime.py`](../../src/server/realtime.py) with the host microphone. Start it with `--profile audio`.

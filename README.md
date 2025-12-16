# LiveKit Assistant

A voice and vision-enabled AI assistant using LiveKit, OpenAI GPT-4o, Deepgram STT, and Silero VAD.

## Running with Docker (Recommended)

### Prerequisites
- Docker and Docker Compose installed
- API keys for LiveKit, Deepgram, and OpenAI

### Setup

1. Copy the example environment file and configure your API keys:
```bash
$ cp .env.example .env
```

2. Edit `.env` and add your API credentials:
```
LIVEKIT_URL=wss://your-livekit-server.livekit.cloud
LIVEKIT_API_KEY=your_api_key_here
LIVEKIT_API_SECRET=your_api_secret_here
DEEPGRAM_API_KEY=your_deepgram_api_key_here
OPENAI_API_KEY=your_openai_api_key_here
```

3. Build and run with Docker Compose:
```bash
$ docker-compose up --build
```

4. To run in detached mode:
```bash
$ docker-compose up -d
```

5. View logs:
```bash
$ docker-compose logs -f
```

6. Stop the assistant:
```bash
$ docker-compose down
```

### Alternative: Build and run with Docker directly
```bash
$ docker build -t livekit-assistant .
$ docker run --env-file .env livekit-assistant
```

## Running without Docker

First, create a virtual environment, update pip, and install the required packages:

```bash
$ python3 -m venv .venv
$ source .venv/bin/activate
$ pip install -U pip
$ pip install -r requirements.txt
```

Set up the required environment variables:

```bash
export LIVEKIT_URL=...
export LIVEKIT_API_KEY=...
export LIVEKIT_API_SECRET=...
export DEEPGRAM_API_KEY=...
export OPENAI_API_KEY=...
```

Then, run the assistant:

```bash
$ python3 assistant.py download-files
$ python3 assistant.py start
```

## Usage

Once running, you can connect to the assistant using the [hosted playground](https://agents-playground.livekit.io/).

The assistant can:
- Respond to voice commands via Deepgram STT
- Process images and video from webcam feed
- Provide witty, conversational responses via OpenAI GPT-4o
- Speak responses using OpenAI TTS
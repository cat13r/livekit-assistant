# Use Python 3.11 slim image as base
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    gcc \
    g++ \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements first for better caching
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -U pip && \
    pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY assistant.py .

# Download required files on build (optional - can be done at runtime)
# RUN python assistant.py download-files

# Set environment variables (will be overridden by docker-compose or runtime)
ENV LIVEKIT_URL=""
ENV LIVEKIT_API_KEY=""
ENV LIVEKIT_API_SECRET=""
ENV DEEPGRAM_API_KEY=""
ENV OPENAI_API_KEY=""

# Expose any necessary ports (if needed)
# EXPOSE 8080

# Run the assistant
CMD ["python", "assistant.py", "start"]

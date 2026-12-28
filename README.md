
# SmolLM2 API

A lightweight OpenAI-compatible API powered by SmolLM2-360M-Instruct.

## Model
- SmolLM2-360M-Instruct
- GGUF Q4_K_S quantization
- llama.cpp inference server

## Endpoints

### Health
GET /health

### Model list
GET /v1/models

### Chat completions
POST /v1/chat/completions

## Python example

Install:

pip install openai

Code:

from openai import OpenAI

client = OpenAI(
    base_url="https://YOUR-RENDER-SERVICE.onrender.com/v1",
    api_key="YOUR_API_KEY"
)

response = client.chat.completions.create(
    model="local-model",
    messages=[
        {"role": "user", "content": "Hello!"}
    ],
    max_tokens=100
)

print(response.choices[0].message.content)

## Security

Set API_KEY in Render environment variables.
Keep your API key private.

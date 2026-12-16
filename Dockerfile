FROM python:3.12
WORKDIR /app
COPY pyproject.toml uv.lock ./
RUN pip install --no-cache-dir uv
RUN uv sync --locked --no-install-project
COPY nltk_data/ /usr/share/nltk_data/

COPY . .
CMD ["uv", "run", "--no-sync", "uvicorn", "main.agent:app", "--host", "0.0.0.0", "--port", "8001"]

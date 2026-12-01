FROM python:3.12
WORKDIR /app
COPY pyproject.toml uv.lock ./
RUN pip install --no-cache-dir uv
RUN uv sync --locked --no-install-project
RUN /app/.venv/bin/python -c "import nltk; nltk.download('stopwords', download_dir='/usr/share/nltk_data')"
RUN /app/.venv/bin/python -c "import nltk; nltk.download('stopwords', download_dir='/usr/share/nltk_data'); nltk.download('punkt_tab', download_dir='/usr/share/nltk_data')"
COPY . .
CMD ["uv", "run", "--no-sync", "uvicorn", "main.agent:app", "--host", "0.0.0.0", "--port", "8001"]

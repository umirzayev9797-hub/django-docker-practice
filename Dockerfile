FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    POETRY_VERSION=2.3.2 \
    POETRY_VIRTUALENVS_CREATE=false

RUN apt-get update && apt-get install -y --no-install-recommends \
    curl build-essential libpq-dev && \
    rm -rf /var/lib/apt/lists/*

RUN curl -sSL https://install.python-poetry.org | python3 -
ENV PATH="/root/.local/bin:$PATH"

WORKDIR /app

# Копируем конфиги
COPY pyproject.toml poetry.lock* /app/

RUN poetry lock

RUN poetry install --no-interaction --no-ansi --no-root

COPY . /app/

CMD ["gunicorn", "mysite.wsgi:application", "--bind", "0.0.0.0:8000"]

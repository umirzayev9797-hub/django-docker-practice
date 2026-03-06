FROM python:3.12-slim

# Настройки для Poetry и Python
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    POETRY_VERSION=1.8.2 \
    POETRY_VIRTUALENVS_CREATE=false

# Установка системных утилит
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    build-essential \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

# Установка Poetry
RUN curl -sSL https://install.python-poetry.org | python3 -
ENV PATH="/root/.local/bin:$PATH"

WORKDIR /app

# Копируем конфиги зависимостей
COPY pyproject.toml poetry.lock* /app/

# Установка без создания виртуального окружения
RUN poetry install --no-interaction --no-ansi --no-root

# Копируем проект
COPY . /app/

# Запуск Gunicorn (путь к wsgi верный: mysite.wsgi)
CMD ["gunicorn", "mysite.wsgi:application", "--bind", "0.0.0.0:8000"]
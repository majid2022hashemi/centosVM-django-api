
FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

ARG UID=1000
ARG GID=1000

RUN groupadd -g $GID majid \
    && useradd -m -u $UID -g $GID majid

WORKDIR /app

COPY requirements.txt .
RUN apt-get update \
    && apt-get install -y curl build-essential libpq-dev gcc postgresql-client \
    && pip install --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

COPY . .


# RUN python manage.py collectstatic --noinput

USER majid

CMD ["gunicorn", "core.wsgi:application", "--bind", "0.0.0.0:8000"]



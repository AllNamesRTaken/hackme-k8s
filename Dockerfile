FROM alpine:latest

RUN apk update
RUN apk add --no-cache python3 py3-pip python3-dev build-base

WORKDIR /app

COPY server/requirements.txt .
COPY server/source ./source

RUN python3 -m venv /app/.venv
RUN source /app/.venv/bin/activate && pip install -r /app/requirements.txt

ENTRYPOINT ["sh", "-c", "source /app/.venv/bin/activate && waitress-serve --port=5000 --call source.server:create_app"]

EXPOSE 5000

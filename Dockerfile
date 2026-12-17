FROM python:3.14-slim@sha256:03d49e06b761277805c529646a538515c22d7b1e2240fc62b704b0e027a2ae2e AS base
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PATH=/home/app/.local/bin:$PATH
RUN useradd --create-home --uid 1000 app \
 && install -d -o app -g app /src
WORKDIR /src
COPY --chown=app:app . /src
USER app

FROM base AS application
RUN pip install --quiet --user --editable .

FROM application AS pytest
RUN pip install --quiet --user --editable ".[tests]"

FROM application AS documentation
RUN pip install --quiet --user --editable ".[documentation]"

FROM application AS quality
RUN pip install --quiet --user --editable ".[mypy,ruff]"

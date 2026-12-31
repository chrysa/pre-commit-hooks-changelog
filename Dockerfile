# uv native: dependencies come from the committed uv.lock (UV-STANDARD).
FROM ghcr.io/astral-sh/uv:0.13.15-python3.14-trixie-slim AS base
ENV UV_LINK_MODE=copy \
    UV_NO_CACHE=1 \
    UV_PROJECT_ENVIRONMENT=/opt/venv \
    PATH="/opt/venv/bin:$PATH"
COPY . /src
WORKDIR /src

FROM base AS application
RUN uv sync --locked --extra pre_commit

FROM application AS pytest
RUN uv sync --locked --extra pre_commit --extra tests

FROM application AS documentation
RUN uv sync --locked --extra pre_commit --extra documentation

FROM application AS quality
RUN uv sync --locked --extra pre_commit --extra ruff --extra mypy

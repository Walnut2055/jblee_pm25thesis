FROM python:3.10-slim-bookworm

# create user #
ARG USER_NAME
ARG USER_PASSWORD
ARG USER_UID
ARG USER_GID

# set work dir #
ENV APP_DIR=/opt/kaq-test
ENV PYTHONPATH=$APP_DIR
WORKDIR $APP_DIR

# set environment #
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    UV_PROJECT_ENVIRONMENT=/usr/local \
    UV_CREATE_VENV=0

# install apt package #
RUN apt-get update --yes && \
    apt-get install --yes build-essential && \
    apt-get install --yes libpq-dev curl vim openssh-server git cron wget sudo && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# install uv #
COPY --from=ghcr.io/astral-sh/uv:0.9.6 /uv /uvx /bin/

# install library using uv #
RUN --mount=type=cache,target=/root/.cache/uv \
    --mount=type=bind,source=pyproject.toml,target=pyproject.toml \
    uv sync --no-install-project

RUN if ! getent group ${USER_GID} >/dev/null; then \
        groupadd --gid ${USER_GID} wheel; \
    fi && \
    useradd --uid ${USER_UID} --gid ${USER_GID} \
            --create-home --shell /bin/bash ${USER_NAME}

RUN echo "${USER_NAME}:${USER_PASSWORD}" | chpasswd && \
    echo "${USER_NAME} ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/${USER_NAME} && \
    chmod 0440 /etc/sudoers.d/${USER_NAME}

RUN mkdir /var/run/sshd && \
    sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin no/' /etc/ssh/sshd_config && \
    sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

# change ownership #
RUN chown -R ${USER_UID}:${USER_GID} ${APP_DIR}
RUN echo 'umask 002' >> /home/${USER_NAME}/.bashrc

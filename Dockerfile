# Moyai on Railway: the upstream image, started in its single-container mode.
# The `quickstart` tag is built by the Moyai team from main after their Docker
# start-up checks pass. Pin a digest here if you need a frozen version.
ARG MOYAI_IMAGE=ghcr.io/berriai/moyai:quickstart
FROM ${MOYAI_IMAGE}

# Everything Moyai keeps (SQLite database, Temporal history, encrypted files and
# the generated encryption key) lives under DATA_DIR, which the template mounts
# as a Railway volume. Losing the volume loses history and stored credentials.
ENV DATA_DIR=/data

# The upstream entrypoint (docker_start.py) gives /data to the unprivileged
# `workspace` user, drops root, then runs this command. `dev` starts the web app,
# an embedded worker and a local Temporal server in one process tree.
CMD ["sh", "-c", "exec moyai dev --host 0.0.0.0 --port \"${PORT:-8787}\""]

FROM base-claude-node

# Environment for pnpm via corepack (for Next/React dev)
ENV PNPM_HOME=/home/node/.local/share/pnpm
ENV PATH=$PNPM_HOME:$PATH

# Enable corepack and install latest pnpm
# Run as root so corepack can create the pnpm symlink in /usr/local/bin,
# then switch back to the non-root user provided by the base image.
USER root
RUN corepack enable \
  && corepack prepare pnpm@latest --activate
USER node

# Workspace directory (already created in base image)
WORKDIR /workspace

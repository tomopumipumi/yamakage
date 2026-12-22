FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    openjdk-17-jre \
    libwebkit2gtk-4.1-0 \
    libjpeg8 \
    libpng16-16 \
    libusb-1.0-0 \
    libgtk-3-0 \
    libsm6 \
    libxext6 \
    libgl1 \
    libglu1-mesa \
    libgl1-mesa-dri \
    fonts-noto-cjk \
    fonts-roboto \
    xvfb \
    openbox \
    xdotool \
    imagemagick \
    x11-utils \
    procps \
    openssl \
    curl \
    unzip \
    git \
    ca-certificates \
    gnupg \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash - \
    && apt-get install -y --no-install-recommends nodejs \
    && npm install -g pnpm@10.33.2 \
    && rm -rf /var/lib/apt/lists/*

RUN usermod -l vscode -d /home/vscode -m ubuntu \
    && groupmod -n vscode ubuntu

RUN mkdir -p \
      /home/vscode/.Garmin/ConnectIQ/Sdks \
      /home/vscode/.Garmin/ConnectIQ/Devices \
      /home/vscode/.Garmin/ConnectIQ/Fonts \
      /home/vscode/.garmin-keys \
      /home/vscode/.local/share/pnpm/store \
      /workspace/node_modules \
    && chown -R vscode:vscode /home/vscode /workspace

COPY docker/headless/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

ENV GDK_BACKEND=x11 \
    LIBGL_ALWAYS_SOFTWARE=1 \
    GARMIN_KEY_PATH=/home/vscode/.garmin-keys/developer_key \
    PNPM_HOME=/home/vscode/.local/share/pnpm

USER vscode
WORKDIR /workspace

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["pnpm", "exec", "monkey-story", "capture", "--headless"]
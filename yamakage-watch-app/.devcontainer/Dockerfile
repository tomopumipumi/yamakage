FROM mcr.microsoft.com/devcontainers/base:noble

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
    fonts-noto-cjk \
    openssl \
    curl \
    unzip \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p \
      /opt/garmin-sdkmanager \
      /home/vscode/.Garmin/ConnectIQ/Sdks \
      /home/vscode/.Garmin/ConnectIQ/Devices \
      /home/vscode/.Garmin/ConnectIQ/Fonts \
      /home/vscode/.garmin-keys \
    && chown -R vscode:vscode /opt/garmin-sdkmanager /home/vscode/.Garmin /home/vscode/.garmin-keys

RUN cat <<'EOF' >> /home/vscode/.bashrc

export PATH="/opt/garmin-sdkmanager/bin:$PATH"
CIQ_CURRENT_CFG="$HOME/.Garmin/ConnectIQ/current-sdk.cfg"
if [ -f "$CIQ_CURRENT_CFG" ]; then
    export GARMIN_SDK_BIN="$(cat "$CIQ_CURRENT_CFG")bin"
    export PATH="$(cat "$CIQ_CURRENT_CFG")bin:$PATH"
fi
EOF

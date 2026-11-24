# Ubuntu 22.04 (Jammy) ベースを使用
# ※ 24.04以降ではSDK Manager必須の libwebkit2gtk-4.0-37 が削除されているため
FROM mcr.microsoft.com/devcontainers/base:jammy

ENV DEBIAN_FRONTEND=noninteractive

# Connect IQ SDK / シミュレータ / SDK Manager に必要な依存パッケージ
RUN apt-get update && apt-get install -y --no-install-recommends \
    openjdk-17-jre \
    libwebkit2gtk-4.0-37 \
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

# SDK Manager のインストール用ディレクトリ（所有権を vscode ユーザーへ）
RUN mkdir -p /opt/garmin-sdkmanager /home/vscode/.Garmin \
    && chown -R vscode:vscode /opt/garmin-sdkmanager /home/vscode/.Garmin

# アクティブなSDKのbinを自動でPATHに通す設定
RUN cat <<'EOF' >> /home/vscode/.bashrc

# Garmin Connect IQ SDK PATH auto-loader
export PATH="/opt/garmin-sdkmanager/bin:$PATH"
CIQ_CURRENT_CFG="$HOME/.Garmin/ConnectIQ/current-sdk.cfg"
if [ -f "$CIQ_CURRENT_CFG" ]; then
    export GARMIN_SDK_BIN="$(cat "$CIQ_CURRENT_CFG")bin"
    export PATH="$(cat "$CIQ_CURRENT_CFG")bin:$PATH"
fi
EOF

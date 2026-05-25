FROM ubuntu:26.04
ARG DEBIAN_FRONTEND=noninteractive
ARG HTTP_PROXY
ARG HTTPS_PROXY

# Install curl, ffmpeg, python3-pip, nodejs, npm. Then clean up.
RUN apt update && apt full-upgrade -y && apt install curl ffmpeg python3-pip nodejs npm -y && apt clean 

# Create user
RUN useradd -mU peertube-runner

# Install transcription model
RUN pip3 install whisper-ctranslate2 --break-system-packages

# Install peertube runner from npm
RUN npm install -g @peertube/peertube-runner 

# Copy entrypoint
COPY entrypoint.sh /entrypoint.sh
RUN chmod +rx /entrypoint.sh

# Set user
USER peertube-runner:peertube-runner

# Set entrypoint script
ENTRYPOINT ["/entrypoint.sh"]

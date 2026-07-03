# Ubuntu 24.04 (Noble Numbat) 기반 이미지
FROM ubuntu:24.04

# apt 설치 시 대화형 프롬프트 방지
ENV DEBIAN_FRONTEND=noninteractive

# vim 설치 + NodeSource 저장소를 통해 최신(Current) Node.js 설치 후 npm을 latest로 업그레이드
RUN apt-get update \
    && apt-get install -y --no-install-recommends curl ca-certificates gnupg vim \
    && curl -fsSL https://deb.nodesource.com/setup_current.x | bash - \
    && apt-get install -y --no-install-recommends nodejs \
    && npm install -g npm@latest \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Claude Code 최신 버전 설치 (npm 방식)
RUN npm install -g @anthropic-ai/claude-code@latest

# 작업 디렉터리 설정
WORKDIR /app

CMD ["bash"]


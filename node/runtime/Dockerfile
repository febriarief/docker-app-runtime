ARG NODE_VERSION=24
FROM node:${NODE_VERSION}-bookworm

ENV TZ=Asia/Jakarta

ARG PM2_VERSION=7.1.2

RUN apt-get update \
    && apt-get install -y --no-install-recommends nano \
    && rm -rf /var/lib/apt/lists/* \
    && npm install --global "pm2@${PM2_VERSION}" \
    && npm cache clean --force \
    && node --version \
    && npm --version \
    && command -v pm2-runtime

WORKDIR /var/www/html

FROM node:24.23.0

ADD . /app
WORKDIR /app

# 土台のイメージが作られた後に出た Debian のセキュリティ修正も取り込む
RUN apt-get update \
    && apt-get upgrade -y \
    && apt-get install -y build-essential libcairo2-dev libpango1.0-dev libjpeg-dev libgif-dev librsvg2-dev \
    && rm -rf /var/lib/apt/lists/*

RUN yarn install

CMD ["yarn", "start"]

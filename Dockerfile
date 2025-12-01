FROM node:20-bullseye-slim
# Python + 빌드 도구 설치

RUN apt-get update && apt-get install -y \
    python3 \
    build-essential \
    mesa-common-dev \
    libgl1-mesa-dev \
    libglu1-mesa-dev \
    libgl1-mesa-glx \
    libx11-dev \
    libxi-dev \
    libxext-dev \
    pkg-config \
    libcairo2-dev \
    libpango1.0-dev \
    libjpeg-dev \
    libgif-dev \
    librsvg2-dev \
    libglew-dev \
    xvfb \
    xauth \
    mesa-utils \
    libglu1-mesa \
    libgl1-mesa-dri \
    libxi6 \
    libxrandr2 \
    libxinerama1 \
    libxcursor1 \
    libx11-xcb1 \
    --no-install-recommends && \
    ln -s /usr/bin/python3 /usr/bin/python && \
    rm -rf /var/lib/apt/lists/*

    
# 앱 디렉토리 생성 및 설정
WORKDIR /app

# package.json과 package-lock.json 복사
COPY . .

# 의존성 설치
RUN npm i @types/pngjs
RUN npm i @types/sharp
RUN npm i gl
RUN npm i canvas
RUN npm i jsdom
RUN npm i raf
RUN npm i @lightningchart/lcjs @lightningchart/lcjs-headless pngjs
RUN npm i axios
RUN npm install

# 앱 소스 복사
COPY . .

# 포트 설정 (필요 시)
EXPOSE 3000

# RUN Xvfb :99 -screen 0 1280x720x24 -ac & export DISPLAY=:99
# CMD ["npm", "start"]

CMD xvfb-run -s "-ac -screen 0 1280x720x24" npm start
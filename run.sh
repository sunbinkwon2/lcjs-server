docker stop server-lc
docker rm server-lc-container
# docker run -d -p 3000:3000 --name server-lc-container server-lc

docker run -it -p 3000:3000 \
  -v ./server.js:/app/server.js \
  --name server-lc-container \
  server-lc
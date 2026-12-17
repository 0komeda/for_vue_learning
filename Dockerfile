FROM node:24-slim

ENV TZ=Asia/Tokyo
WORKDIR /src

CMD ["sh", "-c", "npm install && npm run dev -- --host"]

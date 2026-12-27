FROM node:26-alpine@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33 AS build
WORKDIR /src

COPY package*.json ./
RUN npm install

COPY . .
RUN npm run build

FROM nginx/nginx-unprivileged:1.31.10-alpine@sha256:0b6e0a5899ea3f5f9cb08ffa346501ffce05bc2e7b88f45e1289386667eaaf97
COPY --from=build /src/dist/ /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf

USER 101
EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]

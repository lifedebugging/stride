FROM node AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY tsconfig.json ./
COPY ui ./ui
RUN npm run build:ui
FROM nginx:alpine
COPY --from=build /app/ui /usr/share/nginx/html/
COPY --from=build /app/ui/page.html /usr/share/nginx/html/index.html
COPY assets/ /usr/share/nginx/html/assets/
COPY ui/nginx.conf /etc/nginx/conf.d/default.conf
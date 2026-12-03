# Build Flutter web, then serve with nginx.
FROM ghcr.io/cirruslabs/flutter:stable AS build

WORKDIR /app
COPY pubspec.yaml pubspec.lock ./
RUN flutter pub get

COPY . .
ARG BASE_URL=http://localhost:8088
RUN printf 'BASE_URL=%s\n' "$BASE_URL" > assets/.env \
    && flutter build web --release

FROM nginx:1.27-alpine
COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/build/web /usr/share/nginx/html
EXPOSE 80

FROM hugomods/hugo:exts-0.139.3 AS build
WORKDIR /src
COPY . .
RUN hugo --gc --minify

FROM joseluisq/static-web-server:2
COPY --from=build /src/public /public
ENV SERVER_ROOT=/public SERVER_PORT=8080
EXPOSE 8080

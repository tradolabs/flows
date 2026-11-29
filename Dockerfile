# syntax=docker/dockerfile:1
FROM docker:29-cli AS docker-cli

FROM alpine:3.23
RUN apk add --no-cache ca-certificates libgcc libssl3 nginx zlib \
    && mkdir -p /data/.flows /run/nginx
COPY --from=docker-cli /usr/local/bin/docker /usr/local/bin/docker
COPY --from=cli-builder /out/flows /usr/local/bin/flows
COPY --from=controller-builder /out/flows-controller /usr/local/bin/flows-controller
COPY --from=console-builder /out /usr/share/nginx/html
COPY nginx.conf /etc/nginx/nginx.conf
ENV HOME=/data
WORKDIR /data
VOLUME ["/data/.flows"]
EXPOSE 80
CMD ["sh", "-c", "nginx && exec flows-controller"]

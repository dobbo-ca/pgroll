FROM alpine:3.21 AS download

ARG PGROLL_VERSION=0.16.1
ARG TARGETARCH

RUN apk add --no-cache curl && \
    curl -fsSL "https://github.com/xataio/pgroll/releases/download/v${PGROLL_VERSION}/pgroll.linux.${TARGETARCH}" \
      -o /usr/local/bin/pgroll && \
    chmod +x /usr/local/bin/pgroll

FROM alpine:3.21

COPY --from=download /usr/local/bin/pgroll /usr/local/bin/pgroll

ENTRYPOINT ["pgroll"]

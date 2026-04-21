# pgroll container

Alpine-based container image with [pgroll](https://github.com/xataio/pgroll) for running Postgres schema migrations in Kubernetes Jobs.

## Usage

```bash
docker run --rm ghcr.io/dobbo-ca/pgroll:0.16.1 \
  start migrations/04_add_transforms.json \
  --postgres-url "postgres://user:pass@host:5432/db"
```

## Images

Published to `ghcr.io/dobbo-ca/pgroll:<version>` for `linux/amd64` and `linux/arm64`.

## Building locally

```bash
docker build --build-arg PGROLL_VERSION=0.16.1 -t pgroll:local .
```

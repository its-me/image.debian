# Debian container images

Debian container images built on the [official `debian` images](https://hub.docker.com/_/debian), for five suites (`stable`, `testing`, `unstable`, `oldstable`, `oldoldstable`) in up to three flavors each: default, `slim` and `backports`. Each suite/flavor comes as a base image plus Python, uv and ruff images on top of it, rebuilt daily.

`backports` isn't published for `unstable` or `oldoldstable`, since Debian only maintains a backports pocket for the current `stable` and, during its transition window, `oldstable`. Once `oldoldstable` ages past Debian's LTS window and its security pocket stops publishing, the build drops that source and keeps publishing the last known state.

## Images

Each suite/flavor produces the same four-tier image stack.

### Base

**Dockerfile:** [`Dockerfile`](Dockerfile)\
**Base:** `debian:<suite>`, `debian:<suite>-slim` or `debian:<suite>-backports`

Minimal Debian image, upgraded (`apt-get upgrade`) and with `ca-certificates` installed. Intended as a foundation for other images.

```
docker pull ghcr.io/its-me/debian:latest       # stable, default flavor
docker pull ghcr.io/its-me/debian:slim         # stable, slim flavor
docker pull ghcr.io/its-me/debian:backports    # stable, backports flavor
docker pull ghcr.io/its-me/debian:testing
docker pull ghcr.io/its-me/debian:testing-slim
docker pull ghcr.io/its-me/debian:testing-backports
docker pull ghcr.io/its-me/debian:unstable
docker pull ghcr.io/its-me/debian:unstable-slim
docker pull ghcr.io/its-me/debian:oldstable
docker pull ghcr.io/its-me/debian:oldstable-slim
docker pull ghcr.io/its-me/debian:oldstable-backports
docker pull ghcr.io/its-me/debian:oldoldstable
docker pull ghcr.io/its-me/debian:oldoldstable-slim
```

### Python

**Dockerfile:** [`Dockerfile.python`](Dockerfile.python)\
**Base:** the base image of the same suite/flavor

Adds `python3` and `python3-pip`.

```
docker pull ghcr.io/its-me/debian:python              # stable, default flavor
docker pull ghcr.io/its-me/debian:slim-python         # stable, slim flavor
docker pull ghcr.io/its-me/debian:testing-python
```

### uv

**Dockerfile:** [`Dockerfile.uv`](Dockerfile.uv)\
**Base:** the Python image of the same suite/flavor

Adds [uv](https://github.com/astral-sh/uv), installed from the official prebuilt release binary and verified against its published SHA-256 checksum.

```
docker pull ghcr.io/its-me/debian:uv                  # stable, default flavor
docker pull ghcr.io/its-me/debian:slim-uv             # stable, slim flavor
docker pull ghcr.io/its-me/debian:testing-uv
```

### ruff

**Dockerfile:** [`Dockerfile.ruff`](Dockerfile.ruff)\
**Base:** the Python image of the same suite/flavor

Adds [ruff](https://github.com/astral-sh/ruff), installed from the official prebuilt release binary and verified against its published SHA-256 checksum.

```
docker pull ghcr.io/its-me/debian:ruff                # stable, default flavor
docker pull ghcr.io/its-me/debian:slim-ruff           # stable, slim flavor
docker pull ghcr.io/its-me/debian:testing-ruff
```

## Tags

`<label>` is any suite/flavor other than the `stable` default: `slim`, `backports`; `testing`, `testing-slim`, `testing-backports`; `unstable`, `unstable-slim`; `oldstable`, `oldstable-slim`, `oldstable-backports`; `oldoldstable`, `oldoldstable-slim`.

| Tag | Description |
|-----|-------------|
| `latest` | `stable` base image, default flavor |
| `YYMMDD` | Date-stamped `stable` base image, default flavor |
| `python` | `stable` Python image, default flavor |
| `python-YYMMDD` | Date-stamped `stable` Python image, default flavor |
| `uv` | `stable` uv image, default flavor |
| `uv-YYMMDD` | Date-stamped `stable` uv image, default flavor |
| `uv-<uv version>` | `stable` uv image, default flavor, stamped with the bundled uv release (e.g. `uv-0.11.32`) |
| `ruff` | `stable` ruff image, default flavor |
| `ruff-YYMMDD` | Date-stamped `stable` ruff image, default flavor |
| `ruff-<ruff version>` | `stable` ruff image, default flavor, stamped with the bundled ruff release (e.g. `ruff-0.17.6`) |
| `<label>` | Base image for `<label>` |
| `<label>-YYMMDD` | Date-stamped base image for `<label>` |
| `<label>-python` | Python image for `<label>` |
| `<label>-python-YYMMDD` | Date-stamped Python image for `<label>` |
| `<label>-uv` | uv image for `<label>` |
| `<label>-uv-YYMMDD` | Date-stamped uv image for `<label>` |
| `<label>-uv-<uv version>` | uv image for `<label>`, stamped with the bundled uv release |
| `<label>-ruff` | ruff image for `<label>` |
| `<label>-ruff-YYMMDD` | Date-stamped ruff image for `<label>` |
| `<label>-ruff-<ruff version>` | ruff image for `<label>`, stamped with the bundled ruff release |

## Platforms

Each suite/flavor builds whatever platforms Docker Hub currently publishes for `debian:<suite><flavor-suffix>`, resolved from the upstream manifest at build time: Debian's architecture support shifts as its release cycle rolls forward, especially for `oldstable` and `oldoldstable`, and can differ between flavors of the same suite. The uv and ruff images exclude `linux/arm/v5`, for which neither publishes a binary.

## Registries

| Registry | Image |
|----------|-------|
| GitHub Container Registry | [`ghcr.io/its-me/debian`](https://ghcr.io/its-me/debian) |
| Docker Hub | [`1tsme/debian`](https://hub.docker.com/r/1tsme/debian) |
| Quay.io | [`quay.io/itsme/debian`](https://quay.io/repository/itsme/debian) |

## How it's built

- Each suite/flavor has its own workflow (`.github/workflows/{stable,stable-slim,stable-backports,testing,...}.yaml`, 13 in total), all built from the same four Dockerfiles; the suite, flavor and derived tags are passed in as build-args (`SUITE`, `FLAVOR_SUFFIX`, `BASE_TAG`, `PYTHON_TAG`)
- Every run rebuilds and republishes the suite/flavor's images: daily at 03:00 UTC and on manual dispatch, plus on pushes to `main` for `stable`
- The platform matrix is resolved from `debian:<suite><flavor-suffix>`'s upstream manifest at run time, see [Platforms](#platforms)
- Each image carries an `org.opencontainers.image.version` label set to the Debian release codename (e.g. `trixie`, visible via `docker inspect`)

## License

[MIT](LICENSE)

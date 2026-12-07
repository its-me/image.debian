# Debian container images

Debian container images built on the [official `debian` images](https://hub.docker.com/_/debian), for five suites (`stable`, `testing`, `unstable`, `oldstable`, `oldoldstable`) in up to three flavors each: default, `slim` and `backports`. Each suite/flavor comes as a base image plus Python, uv and ruff images on top of it, rebuilt daily.

Source: [github.com/its-me/image.debian](https://github.com/its-me/image.debian)

`backports` isn't published for `unstable` or `oldoldstable`, since Debian only maintains a backports pocket for the current `stable` and, during its transition window, `oldstable`. Once `oldoldstable` ages past Debian's LTS window and its security pocket stops publishing, the build drops that source and keeps publishing the last known state.

## Images

Each suite/flavor produces the same four-tier image stack.

### Base

**Base:** `debian:<suite>`, `debian:<suite>-slim` or `debian:<suite>-backports`

Minimal Debian image, upgraded (`apt-get upgrade`) and with `ca-certificates` installed. Intended as a foundation for other images.

```
docker pull quay.io/itsme/debian:latest       # stable, default flavor
docker pull quay.io/itsme/debian:slim         # stable, slim flavor
docker pull quay.io/itsme/debian:backports    # stable, backports flavor
docker pull quay.io/itsme/debian:testing
docker pull quay.io/itsme/debian:testing-slim
docker pull quay.io/itsme/debian:testing-backports
docker pull quay.io/itsme/debian:unstable
docker pull quay.io/itsme/debian:unstable-slim
docker pull quay.io/itsme/debian:oldstable
docker pull quay.io/itsme/debian:oldstable-slim
docker pull quay.io/itsme/debian:oldstable-backports
docker pull quay.io/itsme/debian:oldoldstable
docker pull quay.io/itsme/debian:oldoldstable-slim
```

### Python

**Base:** the base image of the same suite/flavor

Adds `python3` and `python3-pip`.

```
docker pull quay.io/itsme/debian:python              # stable, default flavor
docker pull quay.io/itsme/debian:slim-python         # stable, slim flavor
docker pull quay.io/itsme/debian:testing-python
```

### uv

**Base:** the Python image of the same suite/flavor

Adds [uv](https://github.com/astral-sh/uv), installed from the official prebuilt release binary and verified against its published SHA-256 checksum.

```
docker pull quay.io/itsme/debian:uv                  # stable, default flavor
docker pull quay.io/itsme/debian:slim-uv             # stable, slim flavor
docker pull quay.io/itsme/debian:testing-uv
```

### ruff

**Base:** the Python image of the same suite/flavor

Adds [ruff](https://github.com/astral-sh/ruff), installed from the official prebuilt release binary and verified against its published SHA-256 checksum.

```
docker pull quay.io/itsme/debian:ruff                # stable, default flavor
docker pull quay.io/itsme/debian:slim-ruff           # stable, slim flavor
docker pull quay.io/itsme/debian:testing-ruff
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

## License

[MIT](https://github.com/its-me/image.debian/blob/main/LICENSE)

# yt-dlp-docker-script

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Docker Compose](https://img.shields.io/badge/Docker-Compose-2496ed?logo=docker&logoColor=white)](https://docs.docker.com/compose/)
[![yt-dlp](https://img.shields.io/badge/yt--dlp-latest-ff0000?logo=youtube&logoColor=white)](https://github.com/yt-dlp/yt-dlp)
[![Conventional Commits](https://img.shields.io/badge/Conventional%20Commits-1.0.0-fe5196?logo=conventionalcommits&logoColor=white)](CONTRIBUTING.md#commits)

**[yt-dlp](https://github.com/yt-dlp/yt-dlp) in Docker, set up by a single script.**
Python, FFmpeg and yt-dlp are not installed on the host; downloads are saved to
the project folder and are owned by your user, not by root.

## Quick start

```sh
git clone https://github.com/aljazmc/yt-dlp-docker-script.git
cd yt-dlp-docker-script
./project.sh start
docker compose run --rm yt-dlp python3 .local/bin/yt-dlp "https://www.youtube.com/watch?v=VIDEO_ID"
```

`start` builds the image, installs yt-dlp and prints its version. It needs to
be run only once.

## Requirements

- GNU/Linux with Bash
- [Docker](https://docs.docker.com/engine/install/) with the
  [Compose plugin](https://docs.docker.com/compose/install/linux/), running and
  usable without `sudo`

## Usage

| Command | Description |
| --- | --- |
| `./project.sh start` | Builds the image and installs yt-dlp. |
| `./project.sh update` | Updates yt-dlp. Run it regularly, since sites change frequently. |
| `./project.sh clean` | Removes the container, the image, yt-dlp, its caches, the `Dockerfile` and `docker-compose.yml`. Downloads, `cookies.txt` and `command.sh` are kept. |

### Downloading

Any arguments after `yt-dlp` are passed to it; see
[its options](https://github.com/yt-dlp/yt-dlp#usage-and-options):

```sh
docker compose run --rm yt-dlp python3 .local/bin/yt-dlp [OPTIONS] URL
```

To extract only the audio, as MP3:

```sh
docker compose run --rm yt-dlp python3 .local/bin/yt-dlp \
    -x --audio-format mp3 "https://www.youtube.com/watch?v=VIDEO_ID"
```

To download all playlists of a channel, each into its own folder, with pauses
between requests so that the site does not block you:

```sh
docker compose run --rm yt-dlp python3 .local/bin/yt-dlp \
    --sleep-requests 5 --sleep-interval 20 --max-sleep-interval 30 \
    -o "%(uploader)s/%(playlist)s/%(playlist_index)s - %(title)s.%(ext)s" \
    "https://www.youtube.com/user/TheLinuxFoundation/playlists"
```

Long commands can be kept in `command.sh`, which `clean` preserves, as it does
the downloads.

## How it works

`start` writes a `Dockerfile` (Debian with Python and FFmpeg) and a
`docker-compose.yml`, unless they already exist, and installs yt-dlp with pip
into `.local`. The project folder is the container's home directory, and the
container runs with your user and group IDs.

## Troubleshooting

| Symptom | Solution |
| --- | --- |
| `Compose plugin is not installed. Exiting...` | Install the [Compose plugin](https://docs.docker.com/compose/install/linux/); `docker compose version` must succeed. |
| `permission denied` on `/var/run/docker.sock` | Add yourself to the `docker` group with `sudo usermod -aG docker "$USER"`, then log in again. |
| `can't open file` … `.local/bin/yt-dlp` | Run `./project.sh start` first. |
| `HTTP Error 403: Forbidden` or `Unable to extract` | The site has probably changed. Run `./project.sh update`. |
| `Sign in to confirm you're not a bot` | Export the site's cookies from your browser to `cookies.txt` and add `--cookies cookies.txt`. Never share that file, as it contains your session. |
| A change in `project.sh` has no effect | The `Dockerfile` and `docker-compose.yml` are written only once. Run `./project.sh clean`, then `./project.sh start`. |

## License

The script is released under the [MIT License](LICENSE).
[yt-dlp](https://github.com/yt-dlp/yt-dlp/blob/master/LICENSE) (Unlicense) and
[FFmpeg](https://ffmpeg.org/legal.html) (GNU LGPL or GPL) are not part of this
repository. Downloaded content is subject to the terms of the site it comes from.

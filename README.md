# yt-dlp-docker-script

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Docker Compose](https://img.shields.io/badge/Docker-Compose-2496ed?logo=docker&logoColor=white)](https://docs.docker.com/compose/)
[![yt-dlp](https://img.shields.io/badge/yt--dlp-latest-ff0000?logo=youtube&logoColor=white)](https://github.com/yt-dlp/yt-dlp)
[![Conventional Commits](https://img.shields.io/badge/Conventional%20Commits-1.0.0-fe5196?logo=conventionalcommits&logoColor=white)](CONTRIBUTING.md#commits)

**[yt-dlp](https://github.com/yt-dlp/yt-dlp) in Docker, set up by one script.**
Python, FFmpeg and yt-dlp stay off your system, the downloads land in the project
folder, and they belong to you, not to root.

## Quick start

```sh
git clone https://github.com/aljazmc/yt-dlp-docker-script.git
cd yt-dlp-docker-script
./project.sh start
docker compose run --rm yt-dlp python3 .local/bin/yt-dlp "https://www.youtube.com/watch?v=VIDEO_ID"
```

`start` builds the image, installs yt-dlp and prints its version. You need it
only once.

## Requirements

- GNU/Linux with bash
- [Docker](https://docs.docker.com/engine/install/) with the
  [Compose plugin](https://docs.docker.com/compose/install/linux/), running and
  usable without `sudo`

## Usage

| Command | What it does |
| --- | --- |
| `./project.sh start` | builds the image and installs yt-dlp |
| `./project.sh update` | updates yt-dlp; do it often, as sites change often |
| `./project.sh clean` | removes the container, the image, yt-dlp and the files in this folder |

> [!CAUTION]
> `clean` also deletes **your downloads in the project folder**. Only those in
> subfolders, `cookies.txt` and `command.sh` stay. Move what you want to keep
> first.

### Downloading

Everything after `yt-dlp` is up to you, see
[its options](https://github.com/yt-dlp/yt-dlp#usage-and-options):

```sh
docker compose run --rm yt-dlp python3 .local/bin/yt-dlp [OPTIONS] URL
```

Only the sound, as MP3:

```sh
docker compose run --rm yt-dlp python3 .local/bin/yt-dlp \
    -x --audio-format mp3 "https://www.youtube.com/watch?v=VIDEO_ID"
```

All playlists of a channel, each in a folder of its own, with pauses so the site
doesn't block you:

```sh
docker compose run --rm yt-dlp python3 .local/bin/yt-dlp \
    --sleep-requests 5 --sleep-interval 20 --max-sleep-interval 30 \
    -o "%(uploader)s/%(playlist)s/%(playlist_index)s - %(title)s.%(ext)s" \
    "https://www.youtube.com/user/TheLinuxFoundation/playlists"
```

Keep a long command in `command.sh`, which `clean` leaves alone.

## How it works

`start` writes a `Dockerfile` (Debian with Python and FFmpeg) and a
`docker-compose.yml`, unless they exist, and installs yt-dlp with pip into
`.local`. The project folder is the home of the container, which runs with your
user and group id.

## Troubleshooting

| What you see | What to do |
| --- | --- |
| `Compose plugin is not installed. Exiting...` | Install the [Compose plugin](https://docs.docker.com/compose/install/linux/); `docker compose version` must work. |
| `permission denied` on `/var/run/docker.sock` | Add yourself to the `docker` group with `sudo usermod -aG docker "$USER"`, then log in again. |
| `can't open file` … `.local/bin/yt-dlp` | Run `./project.sh start` first. |
| `HTTP Error 403: Forbidden` or `Unable to extract` | The site has changed. Run `./project.sh update`. |
| `Sign in to confirm you're not a bot` | Export your browser's cookies of the site to `cookies.txt` and add `--cookies cookies.txt`. Never share that file: it holds your session. |
| A change in `project.sh` has no effect | The `Dockerfile` and `docker-compose.yml` are written only once. Delete them, run `./project.sh start` and then `docker compose build`. |

## License

The script is under the [MIT License](LICENSE).
[yt-dlp](https://github.com/yt-dlp/yt-dlp/blob/master/LICENSE) (Unlicense) and
[FFmpeg](https://ffmpeg.org/legal.html) (GNU LGPL or GPL) are not part of this
repository. What you download is subject to the terms of its site.

# Contributing to yt-dlp-docker-script

Hello, and thank you for being here! Whether something broke or you have an idea
to make it easier, your help is welcome. If a **site** stopped working, run
`./project.sh update` first: if that doesn't help,
[yt-dlp](https://github.com/yt-dlp/yt-dlp/issues) is the place to report it.

| You want to… | Do this |
| --- | --- |
| Report a bug | Look through the [issues](https://github.com/aljazmc/yt-dlp-docker-script/issues) first. If it is new, open one with the command you ran, the whole output, what you expected, and your operating system and Docker version (`docker --version`). |
| Suggest an idea | Open an issue before you write the code. Tell us the problem it solves, and we will find the best way together. |
| Fix something | Great! See [Making a change](#making-a-change). |
| Improve the docs | Send a pull request right away. Typos count too. |

New to pull requests? You are welcome here. Open yours even if you are unsure
about something, and say what it is: we will sort it out together.

## Making a change

1. Fork the repository and create a branch from `main`, named after the change,
   such as `fix/owner-of-downloads`.
2. Make **one change**. Two fixes are two pull requests.
3. Try it:

   ```sh
   ./project.sh clean
   ./project.sh start
   docker compose run --rm yt-dlp python3 .local/bin/yt-dlp --version
   ./project.sh update
   shellcheck project.sh
   ```

   Work in a clone without downloads, as `clean` deletes them. The `Dockerfile`
   and `docker-compose.yml` are written only once, so without `clean` you try
   the old ones.

   No ShellCheck? [Install
   it](https://github.com/koalaman/shellcheck#installing), or paste the script
   into [shellcheck.net](https://www.shellcheck.net/).

4. Commit it as described in [Commits](#commits).
5. Open a pull request against `main`. Say what you changed, why, and how you
   tried it.

## Coding standards

We are easy-going about questions and strict about code. These rules hold for
every change, whoever makes it:

- **ShellCheck reports nothing.** Fix what it finds; don't silence it. If it is
  wrong, disable that one check on that one line, with a comment that says why.
- **Quote every expansion**, `"$file"`, and declare the variables of a function
  `local`.
- **Fail loudly.** Say on stderr what went wrong and what to do about it, and
  exit with 1.
- **Indent with four spaces**, never with tabs.
- **One script, no dependencies.** `project.sh` needs bash, Docker and the usual
  GNU tools. The `Dockerfile` and `docker-compose.yml` are written by it, and
  never committed.
- **Files belong to the user.** Nothing in the project folder may end up owned
  by root.
- **Pin the version of the base image**, such as `debian:13.8`. yt-dlp is the
  exception: it has to be the latest.
- **`clean` keeps the files of this repository**, by their exact names. A new
  one needs a line in `clean()` and one in `.gitignore`.
- **Cookies stay private.** Nothing prints, copies or commits them.
- **Comments say why**, not what. The code already says what.
- **The README stays true.** A change that makes it wrong also corrects it, in
  the same pull request.

## Commits

Commit messages follow [Conventional
Commits](https://www.conventionalcommits.org/en/v1.0.0/), **without exception**.
The history is our changelog, so it has to read like one. A pull request with
other messages waits until they are rewritten.

```
<type>(<optional scope>): <what the commit does>
```

| Type | For | Example |
| --- | --- | --- |
| `feat` | something new that users can do | `feat: add the update command` |
| `fix` | something that was broken | `fix: keep files in clean by their exact names` |
| `docs` | only documentation | `docs: add an example for subtitles` |
| `refactor` | code that does the same as before | `refactor: write both files in one function` |
| `style` | formatting only | `style: indent start() with four spaces` |
| `chore` | versions, settings and housekeeping | `chore: pin debian to 13.7` |

1. **Pick the type by what changes for the user**, not by the size of the
   change. A new command is a `feat`, a newer Debian a `chore`.
2. **Write an order, in lower case, without a full stop**: `add`, not `added` or
   `adds`.
3. **Be specific.** Someone who reads only this line should know what changed.
4. **Keep it to one line** of at most 72 characters. The reasons go into the
   pull request.
5. **One commit, one change.** If you need an "and", you probably need two
   commits.
6. **Name a scope only if it helps**: the command, as in `fix(clean): …`.
7. **Mark a breaking change** with `!`, as in `feat!:`, and explain in the pull
   request what people have to do.

| Instead of | Write | Because |
| --- | --- | --- |
| `update dockerfile` | `chore: move to debian 13.8` | It has a type, and says what changed. |
| `feat: Added subtitles.` | `feat: embed subtitles with ffmpeg` | An order, in lower case, without a full stop. |
| `chore: fix clean, cleanup` | `fix(clean): keep cookies.txt` | A bug fix is a `fix`. The cleanup is a commit of its own. |

Got one wrong? `git commit --amend` rewords the last commit, and
`git rebase -i main` the earlier ones.

## Before you open the pull request

- [ ] `start`, `update`, a download and `clean` all work
- [ ] The files in the project folder belong to me, not to root
- [ ] `shellcheck project.sh` reports nothing
- [ ] The README is still true
- [ ] No downloads and no `cookies.txt` are committed
- [ ] Every commit is a Conventional Commit, on one line

Thank you for taking the time. It makes a difference!

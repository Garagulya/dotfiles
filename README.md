# Garagulya's dotfiles

My Mac setup: apps, shell and Git, ready to rebuild a new Mac with one script.

Based on [mtshv's dotfiles](https://github.com/mtshv/dotfiles), which build on [Dries Vints's](https://github.com/driesvints/dotfiles).

## What's inside

| File | What it does |
|---|---|
| `fresh.sh` | Sets up a new Mac: Homebrew, Oh My Zsh, apps, Node, links |
| `Brewfile` | Apps and command-line tools, installed with `brew bundle` |
| `.zshrc`, `aliases.zsh` | Zsh with Oh My Zsh |
| `.p10k.zsh` | Powerlevel10k prompt |
| `.macos` | macOS settings (Dock, Finder, keyboard, languages). Not run automatically |
| `git/config`, `git/ignore` | Git settings, and files Git ignores in every repo |
| `git/gh-credential` | Git credential helper: hands Git the `gh` token of one GitHub account |
| `examples/` | Templates for the local-only files below, with placeholders |
| `.githooks/pre-push` | Leak check: blocks a push if an outgoing commit (changes or message) contains a private term |

## Public vs. local

This repo is public, so it holds only generic settings. Anything personal or
work-related lives in local files that are never committed:

| Local file | Holds | Template |
|---|---|---|
| `~/.config/git/local.gitconfig` | Git identities and GitHub logins, picked by folder and remote URL (included last by `git/config`) | `examples/local.gitconfig` |
| `~/.config/git/work.gitconfig` | Work commit identity (included by the file above) | `examples/work.gitconfig` |
| `~/.zshrc.local` | Machine-only shell settings and secrets (loaded last by `.zshrc`) | `examples/zshrc.local` |
| `~/.local/bin/gh` | `gh` wrapper that switches to the work account for work repos | `examples/gh` |
| `~/.config/git/private-patterns` | Words the leak check blocks (one regex per line) | `examples/private-patterns` |

`~/.local/bin/` comes first on `PATH`, so commands there win over Homebrew's.

Without the local Git file, Git refuses to commit (`user.useConfigOnly`) instead of guessing an identity.

## Set up a new Mac

### Before you start

- Update macOS.
- Sign in to the App Store, so `brew bundle` can install App Store apps.

### Install

1. Clone this repo over HTTPS. If macOS asks to install the Command Line Tools, accept and run the command again.

   ```sh
   git clone https://github.com/Garagulya/dotfiles.git ~/.dotfiles
   ```

2. Run the setup script. It asks for your password once.

   ```sh
   ~/.dotfiles/fresh.sh
   ```

3. Restore the local files (see above) from their private backup, or create them from `examples/`: each template says where to copy it and what to replace.

4. Log in to GitHub, once per account:

   ```sh
   gh auth login --hostname github.com --git-protocol https --web
   ```

   Answer **No** to "Authenticate Git with your GitHub credentials?": Git gets its logins from the local Git file, and that prompt would add settings that override it.

5. Restart the Mac.

### After running fresh.sh

These can't be scripted:

- [ ] **macOS settings** (optional): review `.macos` first, since it clears the Dock and remaps Cmd+Space, then run `bash ~/.dotfiles/.macos`.
- [ ] **Safari**: Settings → Advanced → turn on "Show features for web developers" (Develop menu).
- [ ] **Alfred**: Settings → General → set the hotkey to Option+Space.

## Day to day

- **Check who you commit and push as:** `git whoami` in any repo.
- **Add an app:** add it to `Brewfile`, then run `brew bundle --file ~/.dotfiles/Brewfile`.
- **Change a macOS setting:** add it to `.macos` and run `bash ~/.dotfiles/.macos`. Re-running is safe, but it clears the Dock.
- **Machine-only settings and secrets:** put them in the local files above, never in this repo.
- **Pull in mtshv's updates:**

  ```sh
  cd ~/.dotfiles
  git remote add upstream https://github.com/mtshv/dotfiles.git   # once per clone
  git fetch upstream
  git rebase upstream/main
  git push --force-with-lease origin main
  ```

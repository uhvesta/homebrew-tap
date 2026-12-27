# Homebrew Tap for `uh`

Official Homebrew tap for [`uh`](https://github.com/uhvesta/uh) — the execution-order code review and static call/dataflow graph CLI.

- Website & Docs: <https://uh.uhvesta.com/>
- Source Repository: <https://github.com/uhvesta/uh>

## Install

```sh
brew install uhvesta/tap/uh
```

## Upgrade

```sh
brew upgrade uhvesta/tap/uh
```

## Knowledge Base

[Knowledge Base](https://github.com/uhvesta/knowledge-base) keeps notes as structured markdown files in a git repository, with a status on each note, links between notes, a parent tree and full history. This tap has two parts:

- **`kb`** (formula, macOS and Linux): the command line tool. It has every command, `kb serve` for the web app, and `kb install-skills` for coding agents.
- **`knowledge-base`** (cask, macOS): the desktop app, a universal build for Apple silicon and Intel.

Both read the same vaults, so you can use either one or both.

### Install

```sh
brew install uhvesta/tap/kb                      # the CLI and the web app
brew install --cask uhvesta/tap/knowledge-base   # the desktop app
```

### Upgrade

```sh
brew upgrade uhvesta/tap/kb
brew upgrade --cask uhvesta/tap/knowledge-base
```

### Uninstall

```sh
brew uninstall uhvesta/tap/kb
brew uninstall --cask uhvesta/tap/knowledge-base
```

Uninstalling leaves your vaults alone: they're ordinary folders of markdown files.

### First steps with `kb`

```sh
mkdir ~/notes && cd ~/notes
kb init                                   # make this folder a vault (.kb/ and a git repository)
kb new "Sync engine design" --status active --tag sync
kb ls
kb serve                                  # the web app, at http://127.0.0.1:7420
```

`kb serve` prints a link with a one-time access token; open that link in your browser. It listens on this computer only. Use `--port` for another port, and `--host` to let other machines in, but anyone who can reach it and has the token can read and change the vault.

To keep the server running after you close the terminal:

```sh
kb serve start                            # runs in the background and prints the link
kb serve status                           # the link again, and where its log is
kb serve stop
```

The CLI, the server and the desktop app can all be open on the same vault at once; changes made in one show in the others.

Every command takes `--json` for scripts and agents, and `kb --help` lists them all.

### Coding agents

```sh
kb install-skills                         # every agent set up on this computer
kb install-skills --for claude            # or name them: claude, codex, antigravity, copilot
kb install-skills --project .             # the skills into one repository instead
```

This installs a `kb` plugin for Claude Code, Copilot CLI and Antigravity, and the skills for Codex: `kb` for notes in general, `kb-push` and `kb-pull` to move docs in and out, `kb-design-review` to review a doc and leave comments, `kb-comments` to work through comments you left, `kb-capture` for notes for the future, `kb-child` to split work off to a child session, and `kb-handoff` to shelve and resume work (it asks where the handoff goes first). Where `claude` or `copilot` is installed, it turns the plugin on for you. Run it again after `brew upgrade` to update it. The desktop app can do the same from its palette (Cmd-Shift-P, then **Install agent skills**).

### The desktop app

Open **Knowledge Base** from Applications or Spotlight. It opens the vault you had open last, or asks for a folder the first time. **File > Open Vault…** (Cmd-O) switches vaults.

The app is signed ad hoc, not with an Apple developer ID. The cask removes the download's quarantine mark when it installs, so it should open straight away. If macOS still says it can't check the app, or that it's damaged, run:

```sh
xattr -dr com.apple.quarantine "/Applications/Knowledge Base.app"
```

or right-click the app in Finder and choose **Open**.

## review-base

[review-base](https://github.com/uhvesta/knowledge-base/tree/main/crates/rb) (`rb`) checks pull requests out, many at once, and colours what they changed in VS Code's Explorer and Neovim's file tree. It works on its own, and links pull requests to Knowledge Base notes when `kb` is installed.

```sh
brew install uhvesta/tap/rb
rb install            # the VS Code extension, the Neovim plugin and rb's MCP server, for whichever are here
```

`rb install vscode`, `rb install nvim` and `rb install mcp` do one each; `rb uninstall` takes them out. After `brew upgrade uhvesta/tap/rb`, run `rb install` again so the editors match. Then:

```sh
rb pr 12              # check pull request 12 out and print its folder
rb ls                 # your reviews
```

## pointer

[pointer](https://github.com/uhvesta/pointer) suggests your next edit in VS Code and Neovim, with the model you choose.

```sh
brew install uhvesta/tap/pointer
pointerd --install            # sets up VS Code and Neovim, whichever are here
pointerd --install copilot    # only to use GitHub Copilot as the model; needs Node.js
```

After `brew upgrade uhvesta/tap/pointer`, run `pointerd --install` again so the editors match. `pointerd --uninstall` takes it all out.

## cheaphand

[cheaphand](https://github.com/uhvesta/CheapHand) is a lean coding agent on GitHub's Copilot SDK. This tap has two parts:

- **`cheaphand`** (formula, macOS and Linux): the program for the terminal, with the server that every window uses.
- **`cheaphand-desktop`** (cask, macOS): the desktop app, for Apple silicon and Intel. It brings a `cheaphand` program of its own, so it works without the formula.

```sh
brew install uhvesta/tap/cheaphand                  # the terminal
brew install --cask uhvesta/tap/cheaphand-desktop   # the desktop app
```

The first start offers to fetch the Copilot runtime (about 250 MB) into `~/.cheaphand`. cheaphand uses the GitHub sign-in that is on this computer, such as that of `gh`, and the account needs Copilot. Without one, `cheaphand login` signs you in with a code.

```sh
brew upgrade uhvesta/tap/cheaphand && cheaphand setup
brew upgrade --cask uhvesta/tap/cheaphand-desktop
```

The app is signed ad hoc, not with an Apple developer ID. The cask removes the download's quarantine mark when it installs, so it should open straight away. If macOS still says it can't check the app, or that it's damaged, run:

```sh
xattr -dr com.apple.quarantine /Applications/cheaphand.app
```

## bloodcode

[bloodcode](https://github.com/uhvesta/bloodcode) is cheaphand written again in [Blood](https://github.com/anomalyco/blood). It has versions of its own, and lives beside cheaphand: another command, another app and a folder of its own, `~/.bloodcode`.

- **`bloodcode`** (formula, macOS 15 or later and Linux): the program for the terminal.
- **`bloodcode-desktop`** (cask, macOS 15 or later): the desktop app, Bloodcode, for Apple silicon and Intel.

```sh
brew install uhvesta/tap/bloodcode                  # the terminal
brew install --cask uhvesta/tap/bloodcode-desktop   # the desktop app
```

If cheaphand is there, the first start takes over its settings and its Copilot runtime. Its sessions are listed too, and going on with one makes a copy. Nothing in `~/.cheaphand` is changed.

## License

MIT

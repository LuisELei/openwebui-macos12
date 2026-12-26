# Open WebUI 0.14.1 for macOS 12 (Intel) — Unofficial Standalone Install

An unofficial installation guide and script for running **Open WebUI
v0.14.1** on Intel Macs with **macOS 12 Monterey**, using a standalone
Python 3.12 instead of the Python bundled with the Open WebUI desktop app.

> This project is not affiliated with or endorsed by Open WebUI Inc. Open
WebUI is © Open WebUI Inc. and is distributed under the [Open WebUI
License](https://github.com/open-webui/open-webui/blob/main/LICENSE). This
repository contains only installation scripts and documentation. It does
not redistribute Open WebUI, and it does not alter or remove any Open
WebUI branding.

## Requirements

- Intel Mac running macOS 12 Monterey (tested on 12.7.6)
- [Homebrew](https://brew.sh)
- Python 3.12 installed separately, for example with `brew install
python@3.12`
- About 4 GB of free disk space

Homebrew no longer publishes precompiled Python builds for macOS 12, so
`brew install python@3.12` compiles from source. Expect 30 to 60 minutes
on an Intel Mac; most of that time is spent building OpenSSL and Python.

## Installation

1. Install Python 3.12:

   ```bash
   brew install python@3.12
   ```

2. Clone this repository:

   ```bash
   git clone https://github.com/LuisELei/openwebui-macos12.git
   cd openwebui-macos12
   ```

3. Run the install script:

   ```bash
   ./install.sh
   ```

   The script creates a virtual environment at `~/openwebui-standalone`,
installs `open-webui==0.14.1` without dependencies, and then installs the
pinned dependencies listed in `requirements.txt`.

## Starting the server

```bash
~/openwebui-standalone/bin/open-webui serve --port 8080
```

Then open <http://localhost:8080> in your browser or connect the Open
WebUI desktop app to that address.

## Start and stop shortcuts (optional)

`scripts/openwebui-functions.zsh` adds two commands to your shell:

```bash
openwebui start   # starts the server in the background on port 8080
openwebui stop    # stops it
```

To install them, run `./scripts/add-to-zshrc.sh`. It appends the functions
to `~/.zshrc` only if they are not already there. Open a new Terminal
window, or run `source ~/.zshrc`, to use them.

## Start at login (optional)

`scripts/install-launchagent.sh` creates a macOS LaunchAgent so the server
starts when you log in. Remove it with `scripts/uninstall-launchagent.sh`.

## Known limitations

- **0.14.1 is the last supported version on this Mac.** Versions 0.14.2 and
later require PyTorch 2.4, which has no build for macOS 12 Intel. Do not
upgrade with the in-app update button.

- **Pinned dependency substitutions.** Some packages required by 0.14.1
have no wheels for macOS 12 Intel. The script substitutes these versions:
`brotlicffi` 1.1.0.0, `google-re2` 1.1.20240702, `onnxruntime` 1.19.2, and
`transformers` 4.57.6. OpenCV is not installed. Dependency conflict
warnings from pip are expected.
- **PyTorch 2.2.2 is the last version available for this platform.** Local
embedding models run with it, but versions 0.14.2 and later need PyTorch
2.4 or newer and cannot be installed here.
- **No Ollama, no GPU.** Local model servers are not configured.
- **Unofficial.** Problems specific to this setup should not be reported
to Open WebUI Inc.

## Where your data lives

- Database: `~/openwebui-standalone/lib/python3.12/site-packages/open_webui/data/webui.db`
- Secret key: `~/.webui_secret_key`

Back up both before updating or reinstalling. Losing the secret key
invalidates existing sessions, and losing the database removes your
users, chats, and configuration.

## Uninstall

```bash
rm -rf ~/openwebui-standalone ~/.webui_secret_key
```

Remove the `openwebui` block from `~/.zshrc` if you added it, and delete
the LaunchAgent with `scripts/uninstall-launchagent.sh` if you created one.

## Files

- `install.sh`: creates the environment and installs the pinned
dependencies.
- `requirements.txt`: the dependency list that was tested.

## Using the desktop app

You can use the Open WebUI desktop app as the interface instead of a browser. Download the Intel build:

- [open-webui-x64.dmg (v0.0.20)](https://github.com/open-webui/desktop/releases/download/v0.0.20/open-webui-x64.dmg)

Start the server first, then open the app and connect it to `http://localhost:8080`. The app works as a window to the server, so the server must be running while you use it. You can also use the same address in your browser.

## Troubleshooting

- **`Python 3.12 is required`**: install it with `brew install
python@3.12`, then run the script again.
- **A package fails with "no matching distribution"**: check
`requirements.txt` against the substitutions listed above.
- **Server does not start**: run it in the foreground to see the full
error, and check that port 8080 is free with `lsof -iTCP:8080
-sTCP:LISTEN`.

- **`Permission denied` when running a script**: the files may have lost
their execute permission (for example, after downloading a ZIP). Restore
it with `chmod +x install.sh scripts/*.sh`.

## License

This repository's scripts and documentation are released under the MIT
License. Open WebUI itself is governed by the Open WebUI License.

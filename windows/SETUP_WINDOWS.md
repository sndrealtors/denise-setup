# Windows Denise Setup

Use this only for first-time setup. Do not upload property photos yet.

## 1. Run The Setup Script

In Codex, ask it to run:

```powershell
powershell -ExecutionPolicy Bypass -File windows\denise_setup_windows.ps1
```

The script checks:

- GitHub CLI
- Node.js / npm
- Higgsfield CLI install path

## 2. Login To GitHub

If GitHub CLI says you are not logged in, run:

```powershell
gh auth login --hostname github.com --git-protocol https --web
```

If the browser does not open, manually open:

```text
https://github.com/login/device
```

Then enter the code shown in Codex or Terminal.

## 3. Login To Higgsfield

Run:

```powershell
$env:USERPROFILE\.snd_robot\higgsfield-cli\node_modules\.bin\higgsfield.cmd auth login
```

Use your own Higgsfield account.

## 4. Install Denise

After GitHub and Higgsfield both pass, ask Codex:

```text
Install Denise from Sophia's private repo:
https://github.com/sndrealtors/snd-property-reel

Use my own GitHub account.
Run Denise first-run setup only.
Do not process photos yet.
Do not use Higgsfield credits yet.
```

# Denise Setup Helper

Public setup-only guide for SND Robot 24/7 team members.

This repo helps you connect your own:

- GitHub account
- Higgsfield account
- Codex session

It does not contain the private Denise property reel workflow.

## Start Here

Open Codex and paste this:

```text
Please help me set up Denise access using this public setup guide:
https://github.com/sndrealtors/denise-setup

I am not technical. Guide me step by step.
Do not process property photos.
Do not use Higgsfield credits.
Do not ask me to upload photos yet.
Do not ask me for browser cookies, document.cookie, session tokens, passwords, or API keys.

Help me connect:
1. my own GitHub account
2. my own Higgsfield account

After setup passes, help me install Denise from Sophia's private repo:
https://github.com/sndrealtors/snd-property-reel

Stop when Denise setup passes. Do not run the property workflow yet.
```

## What You Need

- Codex installed and signed in with your own Codex account
- Your own GitHub account
- Access accepted for Sophia's private Denise GitHub repo
- Your own Higgsfield account

## Windows Quick Setup

Ask Codex to run:

```powershell
powershell -ExecutionPolicy Bypass -File windows\denise_setup_windows.ps1
```

If browser login does not open, manually open:

```text
https://github.com/login/device
```

Then enter the code shown by GitHub CLI.

## Mac Quick Setup

Ask Codex to run:

```bash
bash mac/denise_setup_mac.sh
```

## Safety Rules

- Use your own GitHub and Higgsfield accounts.
- Do not paste passwords into Codex.
- Do not paste browser cookies.
- Do not paste `document.cookie`.
- Do not paste session tokens or API keys.
- Do not upload property photos until setup has passed.

## After Setup Passes

Open a new Codex chat, drag in the property photos, and type:

```text
Denise
```

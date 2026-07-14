AI CLI Setup & Subscription Connector v2
============================================================
English guide. Korean guide: readme.txt

1. What is this tool?
------------------------------------------------------------
This is a small Windows helper that installs the following tools and opens
their official sign-in flows so you can connect your own AI account:

- Node.js LTS and npm: runtime used to install the CLI packages
- Codex CLI: command-line client for ChatGPT or OpenAI API accounts
- Claude Code CLI: command-line client for Claude subscriptions or Anthropic
  Console accounts
- kordoc: a document-to-Markdown extractor for formats including HWP and PDF

This repository does not contain AI accounts, API keys, or login tokens.
Credentials are handled and stored directly by each official CLI on your PC.
This script does not collect or transmit your credentials or document content.

2. Requirements
------------------------------------------------------------
- Windows 10 or Windows 11
- Internet connection
- PowerShell 5.1 or later
- Permission to install software
- An eligible account for the service you intend to use

Account examples:
- Codex: a ChatGPT plan with Codex access, or an OpenAI API account
- Claude Code: Claude Pro, Max, Team, or Enterprise, or an Anthropic Console
  account

Important:
- This helper does not charge any fee by itself.
- Subscription usage and limits are controlled by the relevant provider.
- Choosing API-key or Console-based access may incur separate API charges.
- On a managed computer, follow your organization's software and security
  policies before running the installer.

3. Quick start
------------------------------------------------------------
1) Download the entire folder and extract it.
2) Double-click setup_ai_cli.bat.
3) Review and approve any Windows installation prompt.
4) When installation finishes, select an account to connect:

   1) Connect ChatGPT - Codex
   2) Connect Claude   - Claude Code
   3) Connect both
   0) Install only and sign in later

5) Complete the official sign-in flow in the new command window or browser.

You can run the PowerShell file directly, but Windows execution policy may
block it. For most users, setup_ai_cli.bat is recommended. The batch file
bypasses PowerShell execution policy only for the current invocation and runs
setup_ai_cli.ps1 from the same folder.

4. What the script does
------------------------------------------------------------
The script performs these steps:

1) If npm is missing, try to install Node.js LTS with winget.
2) If winget installation is unavailable, try the latest LTS MSI from
   nodejs.org.
3) Install these global npm packages:
   - @openai/codex
   - @anthropic-ai/claude-code
   - kordoc
4) Open the official CLI sign-in flow selected by the user.
5) Display detected versions.

If a command is already installed, the script keeps the existing installation
and does not reinstall or update it.

5. Verify the installation
------------------------------------------------------------
Open a new PowerShell window and run:

node --version
npm --version
codex --version
claude --version
kordoc --version

To check sign-in or launch a client:

codex login status
claude

Inside Claude Code, enter /login if sign-in is required and /exit to close it.

6. Troubleshooting
------------------------------------------------------------
[The window closes immediately]
- Run setup_ai_cli.bat, not setup_ai_cli.ps1.
- Keep setup_ai_cli.bat and setup_ai_cli.ps1 in the same folder.
- To see the full error, open PowerShell in the folder and run:

  powershell -NoProfile -ExecutionPolicy Bypass -File .\setup_ai_cli.ps1

[Node.js or npm installation fails]
- Right-click setup_ai_cli.bat and select Run as administrator.
- If it still fails, install Node.js LTS from
  https://nodejs.org/en/download, open a new PowerShell window, and run the
  helper again.

[Codex, Claude Code, or kordoc installation fails]
- Confirm that npm --version works in a new PowerShell window.
- Check whether a corporate network, VPN, proxy, or security product blocks
  npm registry access.
- Retry an individual installation with:

  npm install -g @openai/codex
  npm install -g @anthropic-ai/claude-code
  npm install -g kordoc

[The command is not recognized]
- Close all open PowerShell and Command Prompt windows, then open a new one.
- Sign out of Windows or restart the PC if the updated PATH is not visible.

[The browser does not open]
- Copy the URL shown in the sign-in window and open it in Chrome or Edge.
- Never share the URL, authorization code, API key, or token with another
  person.

7. Uninstall
------------------------------------------------------------
Run these commands in PowerShell:

npm uninstall -g @openai/codex
npm uninstall -g @anthropic-ai/claude-code
npm uninstall -g kordoc

To remove Node.js as well, use Windows Settings > Apps > Installed apps.
Removing a CLI does not cancel a subscription on the provider's website.

8. Security notes
------------------------------------------------------------
- Review setup_ai_cli.ps1 from the GitHub repository before running it.
- Do not capture or share login tokens, API keys, or authorization codes.
- Do not run modified copies from an unknown source.
- This script downloads software from nodejs.org and the npm registry and
  installs packages globally. Confirm that this is allowed by your
  organization's security policy.

9. Official documentation
------------------------------------------------------------
- Node.js: https://nodejs.org/en/download
- Codex: https://github.com/openai/codex
- Codex authentication: https://developers.openai.com/codex/auth
- Claude Code setup: https://code.claude.com/docs/en/setup
- kordoc: https://github.com/chrisryugj/kordoc

10. Files
------------------------------------------------------------
- setup_ai_cli.bat : Windows double-click launcher
- setup_ai_cli.ps1 : PowerShell installer and sign-in connector
- readme.txt       : Korean guide
- readme_en.txt    : English guide

OpenAI, ChatGPT, Codex, Anthropic, Claude, and kordoc are trademarks or
projects of their respective owners. This repository is not an official
distribution repository for those services; it is an independent helper that
installs their official CLI packages.

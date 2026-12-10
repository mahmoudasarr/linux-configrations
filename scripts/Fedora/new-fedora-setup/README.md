# New-Fedora-Setup

My personal post-installation script for Fedora. Instead of repeating the same steps after every fresh install, I run one script and get my system the way I like it.

## The Idea

* **One run:** takes a fresh Fedora install to a ready-to-work environment.
* **My workflow:** the choices in it reflect how I work, with a focus on development and privacy.
* **Easy to change:** the script is split into commented sections. Add what you need and comment out (`#`) what you don't.

The script itself is the full, up-to-date list of what gets installed, removed and configured.

## ⚠️ Before You Run It

* **Read the script first.** It uses `sudo`, removes some default apps, adds third-party repositories and runs installers downloaded from the internet.
* Your hardware and needs may differ from mine, so adjust it to fit.
* It stops at the first failed command. Fix the cause, then run it again.

## Usage

From the folder that contains the script:

```bash
chmod +x new-fedora-setup.sh
./new-fedora-setup.sh
```

Reboot when it finishes.

## License

This project is open-source. Feel free to use, modify, or fork it to suit your personal setup.

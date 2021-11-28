From: "watkinsr" <watkinsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma5 does not use extraLayouts
Date: Sun, 28 Nov 2021 04:27:51 +0000
Message-ID: <147652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147652
X-GitHub-Login: watkinsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using Plasma either on X or Wayland I'd expect to be able to find an extraLayout when trying to change the keyboard layout however this does not work.
### Steps To Reproduce
Steps to reproduce the behavior:
1. Set a extraLayout in your nixos configuration
2. Use Plasma wayland or Xorg
3. Do not find the extraLayout in system settings -> keyboard layout

### Expected behavior
When using KDE I expect to be able to use extraLayouts set in my nixos configuration.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147652

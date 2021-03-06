From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mouse cursor at different position than displayed on second screen
Date: Sat, 06 Mar 2021 16:05:15 +0000
Message-ID: <115264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115264
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The mouse cursor is at a different position than displayed, but only on my second screen. I have mainly firefox open, with 1250 tabs. This issue occur on firefox windows on the second screen, but not on firefox windows on the main screen. Also not on windows that i have moved from the main screen to the second one. Also not other prrograms i start and move to the second screen.

See this screen recording: https://peertube.social/videos/watch/532fe811-caac-47bb-8925-c243bc4c5535

this happened after i started firefox again after it crashed, because the ram + swap was full

i remember having this issue before, once

**To Reproduce**
i don't think i can reproduce it

Steps to reproduce the behavior:
1. ...
2. ...
3. ...

**Expected behavior**
mouse clicks at position the cursor points to

**Additional context**
I use the Pantheon desktop.

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.1, NixOS, 21.05pre273435.0aeba64fb26 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager-20.09, nixos-21.05pre273435.0aeba64fb26, nixos-hardware, nixos-unstable-21.05pre273435.0aeba64fb26"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115264

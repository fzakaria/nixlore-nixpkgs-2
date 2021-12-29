From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elementary web does not render websites
Date: Wed, 29 Dec 2021 18:49:13 +0000
Message-ID: <152612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152612
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Here is a demonstration video: https://youtu.be/wGp0jpSEB_U

This is how it looks:

![Screenshot from 2021-12-29 19-40-42](https://user-images.githubusercontent.com/91113/147693445-e3b162a9-1313-4d26-8cfb-e225918bf9e1.png)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open elementary Web
2. Visit some pages
3. Instead of pages, you see dark grey (with dark mode)

### Expected behavior
Working browser that renders websites

### Additional context
This is not a new issue. I had it on NixOS as long as i can think.

The browser did also not work on elementary OS. Pages like youtube crash. So i never considered a usable program.

### Notify maintainers
@bobby285271 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.88, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"home-manager-21.11, nixos-21.11.334797.6979c0e49bb, nixos-hardware, nixos-unstable-22.05pre340469.cb372c3b888"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152612

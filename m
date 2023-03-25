From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Liferea 1.14.1 through 1.14.3 (release-22.11) hangs, crashes on startup
Date: Sat, 25 Mar 2023 20:15:01 +0000
Message-ID: <223128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223128
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Upstream issue: [Liferea 1.14.1 crash when refreshing feeds.](https://github.com/lwindolf/liferea/issues/1212)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Upgrade to latest Liferea on release-22.11
2. Run Liferea

### Notify maintainers

@romildo (maintainer) @ryantm (1.14.1 upgrade)

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.103, NixOS, 22.11 (Raccoon), 22.11.3299.9ef6e7727f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223128

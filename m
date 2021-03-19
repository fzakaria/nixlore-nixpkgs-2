From: "klautcomputing" <klautcomputing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: x1 nano fn keys and other issues
Date: Fri, 19 Mar 2021 20:09:25 +0000
Message-ID: <116962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116962
X-GitHub-Login: klautcomputing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Fn keys on the x1 nano seem to not work with the exception of the disable WiFi one.
Screen brightness cannot be adjusted via e.g. `light`.

**To Reproduce**
Steps to reproduce the behavior:
1. buy a x1 nano
2. install nixos
3. press fn keys
4. try to change display brightness with e.g. `light`

**Expected behavior**
Fn keys and brightness should work

**Additional context**
tbh I am not sure this is a NixOS or "the Linux Kernel hasn't caught up with new hardware yet" problem. 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.6, NixOS, 21.05pre276515.1f77a4c8c74 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre276515.1f77a4c8c74"`
 - channels(leex): `"home-manager-20.09, nixpkgs-unstable-21.05pre276390.2996d6df1de"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Any ideas are appreciated! :+1:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116962

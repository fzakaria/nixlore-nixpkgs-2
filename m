From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing icon for gnome-shell-system-monitor
Date: Tue, 08 Dec 2020 17:16:22 +0000
Message-ID: <106366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106366
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The system-monitor GNOME Shell extension does not display the correct icon.
![missing icon](https://user-images.githubusercontent.com/761151/101517076-9860a600-3980-11eb-9294-a7a47b86d743.png)

**To Reproduce**
Steps to reproduce the behavior:
1. Install `gnomeExtensions.system-monitor`
2. Enable the extension
3. Check the "Show icon" box in the extension's settings.

**Expected behavior**

The following icon should be shown:
![good icon](https://user-images.githubusercontent.com/761151/101517422-09a05900-3981-11eb-9ebb-298c4c5484be.png)

**Notify maintainers**

@jtojnar @zowoq

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.12, NixOS, 21.03pre257339.83cbad92d73 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(eduardosm): `""`
 - channels(root): `"nixos-21.03pre257339.83cbad92d73"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106366

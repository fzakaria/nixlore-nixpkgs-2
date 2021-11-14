From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't change a cursor theme in KDE (Wayland)
Date: Sun, 14 Nov 2021 03:24:22 +0000
Message-ID: <145844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145844
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KDE settings do not change the cursor theme.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run Plasma (Wayland) session
2. Open the settings
3. Pick a cursor theme

### Expected behavior
A cursor should use the cursor theme selected in the settings.

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.78, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(root): `"nixos-21.11pre329879.c5ed8beb478"`
 - channels(suhr): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145844

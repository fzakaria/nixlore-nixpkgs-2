From: "flisk" <flisk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam games fail to start with "Couldn't find matching GLX visual"
Date: Thu, 10 Dec 2020 00:29:40 +0000
Message-ID: <106503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106503
X-GitHub-Login: flisk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Attempting to start TF2 through Steam currently yields an error popup:

> Failed to create SDL window: Couldn't find matching GLX visual

**Additional context**
This issue has been previously reported on Valve's Source 1 games issue tracker: https://github.com/ValveSoftware/Source-1-Games/issues/3455

**Notify maintainers**
@jagajaga

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.81, NixOS, 20.09.2190.78dc359abf8 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2190.78dc359abf8, nixos-unstable-21.03pre257780.e9158eca70a"`
 - channels(tobias): `"nixos-unstable-21.03pre255600.24eb3f87fc6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106503

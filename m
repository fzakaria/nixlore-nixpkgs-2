From: "AbleTheAbove" <AbleTheAbove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenMW not launching
Date: Fri, 01 Sep 2023 11:37:09 +0000
Message-ID: <252760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252760
X-GitHub-Login: AbleTheAbove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.



### Steps To Reproduce
Steps to reproduce the behavior:
1. install `openmw`
2. run openmw-launcher

### Expected behavior
The openmw launcher opens

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers


@abbradar 
@marius851000 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.730.85bcb95aa83`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252760

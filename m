From: "sachnr" <sachnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rtl8814au drivers build failure
Date: Tue, 20 Dec 2022 18:53:24 +0000
Message-ID: <207031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207031
X-GitHub-Login: sachnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *pkgs.linuxKernel.packages.linux_6_1.rtl8814au*

### Build log
[gist](https://gist.github.com/sachnr/58d141450c9e26061cb160ccdfa1d9ea)

### Additional context
Add any other context about the problem here.

### Notify maintainers

@Lassulus

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0, NixOS, 22.11 (Raccoon), 22.11.1008.0938d73bb14`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(sachnr): `"nixpkgs"`
 - channels(root): `"nixos-22.11, nixos-22.11-22.11"`
 - nixpkgs: `/home/sachnr/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207031

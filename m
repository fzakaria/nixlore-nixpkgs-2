From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: 1 dependencies of derivation '/nix/store/gyaqib3j5k54m2y9fp3afgrszr7qbwfy-vscode-extension-ms-python-python-2022.19.13351014.drv' failed to build
Date: Fri, 20 Jan 2023 19:16:04 +0000
Message-ID: <211807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211807
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `vscode-extensions.ms-python.python`

### Build log
https://gist.github.com/f5dafd4ea2a761a8937367095bc9e445

### Additional context
Unusual overriden dependency fails to build

### Notify maintainers
@jraygauthier
@jfchevrette

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.3, NixOS, 23.05 (Stoat), 23.05.20230119.d7705c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos, nixpkgs"`
 - channels(anselmschueler): `""`
 - nixpkgs: `/nix/store/ci0324339l5i3x7q68vigpfcf1jicsgs-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211807

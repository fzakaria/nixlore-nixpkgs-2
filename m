From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: biber
Date: Thu, 01 Jun 2023 18:36:09 +0000
Message-ID: <235434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235434
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build -A biber`

### Build log

https://hydra.nixos.org/build/222252165/nixlog/1

### Additional context

https://hydra.nixos.org/build/222252165

### Notify maintainers

@tteggel

### Metadata

Confirmed locally against recent master (ddb3455e152edb633e171d51a5c1f12ae8d22641)

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.30, NixOS, 23.11 (Tapir), 23.11.20230528.4e37b4e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/39fplqnf7hlw1gpcnq9zfp4bhlrhxqgs-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235434

From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Plymouth option boot.plymouth.logo
Date: Wed, 15 Mar 2023 23:54:42 +0000
Message-ID: <221391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221391
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

https://github.com/NixOS/nixpkgs/blob/9b8e5abb18324c7fe9f07cb100c3cd4a29cda8b8/nixos/modules/system/boot/plymouth.nix#L101-L104 does not match https://github.com/NixOS/nixpkgs/blob/9b8e5abb18324c7fe9f07cb100c3cd4a29cda8b8/nixos/modules/system/boot/plymouth.nix#L100

## Proposal

1. What is currently in Default can be moved to Example (or give an other example)
2. Default should reflect the actual default

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

@cillianderoiste

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221391

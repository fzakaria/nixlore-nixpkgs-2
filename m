From: "asciimoth" <asciimoth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Add instructions for updating maintainer's GPG key
Date: Tue, 15 Aug 2023 05:26:42 +0000
Message-ID: <249266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249266
X-GitHub-Login: asciimoth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

From [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) and/or [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) it is not clear how to update information about the maintainer's GPG key in the maintainer-list.nix.
Should the update commit be signed with a new key or an old one?
What should the maintainer do if the old key is revoked or lost?

## Proposal

Describe in [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) the procedure for updating maintainer information for common cases. Including for the GPG key change case.

## Checklist

- [X] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [X] checked [open documentation issues] for possible duplicates
- [X] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249266

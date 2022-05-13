From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] semgrep: init at 0.92.0
Date: Fri, 13 May 2022 04:56:54 +0000
Message-ID: <172808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172808
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Built on platform(s)
  - [x] x86_64-linux
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

RFC. This is nice tool (although not supporting Nix language), and I would like to have it in Nixpkgs.

Packaging quality is, hm, not Debian level, but the only two distributions that package it at all -- Arch (AUR) and Gentoo, also use upstream binaries.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172808
base-commit: 6925d06dd1e2039835ffe749cda11660431ffefa

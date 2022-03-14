From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages/boto: enable Python 3.9
Date: Mon, 14 Mar 2022 05:22:37 +0000
Message-ID: <164072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164072
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable and test boto with python 3.9.

- Built on platform(s)
  - [x] x86_64-linux
  - [x] x86_64-darwin
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)

@costrouc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164072
base-commit: b11029f2406422188e0dea35c494a851ab9d302b

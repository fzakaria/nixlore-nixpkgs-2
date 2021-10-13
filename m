From: "tdemin" <tdemin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] librespot: 0.1.6 -> 0.3.0, remove Cargo lock
Date: Wed, 13 Oct 2021 19:47:16 +0000
Message-ID: <141558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141558
X-GitHub-Login: tdemin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New version

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141558
base-commit: 9cb521994ec836a8a76258bedef6fc1409710d0c

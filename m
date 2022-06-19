From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] em100: init at unstable-2022-05-02-86631c9
Date: Sun, 19 Jun 2022 08:08:37 +0000
Message-ID: <178213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178213
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The second commit adds a new package for the [`em100`](https://www.coreboot.org/EM100pro) tool written (mostly) by the coreboot team for the [Dediprog EM100Pro SPI Flash Emulator](https://www.dediprog.com/product/EM100Pro-G2).

The first commit adds myself (amjoseph) to `maintainers.nix`.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178213
base-commit: ef3fe254f3c59455386bc92fe84164f9679b92b1

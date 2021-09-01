From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] linuxHeaders: 5.12 -> 5.14
Date: Wed, 01 Sep 2021 07:24:46 +0000
Message-ID: <136358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136358
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Fixed `libsanitizer` build on `gcc` and `compiler-rt` packages.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136358
base-commit: 4b46e03aa12bef63eafddb51ce0439e786a66575

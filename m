From: "punkeel" <punkeel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: kcov on Darwin
Date: Tue, 06 Jun 2023 18:15:32 +0000
Message-ID: <236321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236321
X-GitHub-Login: punkeel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Code coverage tester for compiled programs, Python, and shell scripts

kcov is already supported by Nix on Linux: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/analysis/kcov/default.nix, but not on Darwin


This package is supported by [Brew](https://github.com/Homebrew/homebrew-core/blob/69f3a9e0ed6e972f58113d2178fb150c5c953d94/Formula/kcov.rb) **on macOS**, and they don't seem to be patching it?


**Maintainers**
cc @gal_bolle @ekleog

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236321

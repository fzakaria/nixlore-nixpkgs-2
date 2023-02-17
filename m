From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_webkitgtk:_2.38.4_=E2=86=92_2.38.5?=
Date: Fri, 17 Feb 2023 14:19:08 +0000
Message-ID: <216808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216808
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://webkitgtk.org/2023/02/15/webkitgtk2.38.5-released.html
https://webkitgtk.org/security/WSA-2023-0002.html

CVE-2023-23529

###### Things done

- [x] Viewed `cmake` changes in [diff](https://salsa.debian.org/webkit-team/webkit/-/commit/a52b55ddc16d5.diff).
- [x] [`configurePhase` runs](https://github.com/NixOS/nixpkgs/blob/a44f389aaef18a7d5435bbc6d9b0a01f17ad06dd/doc/stdenv/stdenv.chapter.md#building-a-stdenv-package-in-nix-shell-sec-building-stdenv-package-in-nix-shell).
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/216808
base-commit: 835425849185b3ca120c6abd5f1bdd6ff9f3f9f9

From: "felixonmars" <felixonmars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: fix wrong flag in description of `bindnow`
Date: Wed, 27 Sep 2023 10:12:37 +0000
Message-ID: <257625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257625
X-GitHub-Login: felixonmars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Fix wrong flag in description of `bindnow`.

`-z bindnow` doesn't exist. The actual flag added is `-z now`.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/257625
base-commit: f3dab3509afca932f3f4fd0908957709bb1c1f57

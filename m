From: "xbonnetain" <xbonnetain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install write_stylus-209
Date: Thu, 04 Jun 2020 10:47:17 +0000
Message-ID: <89473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89473
X-GitHub-Login: xbonnetain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The installation of write_stylus fails because the file https://oyra.eu/write/icon.tar.gz does not exists.

**To Reproduce**
Steps to reproduce the behavior:
1. run `nix-env -i write_stylus`

**Expected behavior**
The package is installed.

**Additional context**
Note that the version 209 is outdated, and the version 300 is available upstream.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89473

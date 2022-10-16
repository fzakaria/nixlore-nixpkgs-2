From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] backport 22.05 - libtoxcore_0_1: remove
Date: Sun, 16 Oct 2022 18:43:39 +0000
Message-ID: <196308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196308
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This version of Toxcore has known vulnerabilities and needs to disapear from the Tox DHT.

It's not used anywhere in tree but needs to be gone regardless.

###### Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/196308
base-commit: bf82ac1f931c11a551abef3cf022d2faeab500ed

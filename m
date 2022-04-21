From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wasmtime: 0.35.2 -> 0.36.0
Date: Thu, 21 Apr 2022 07:13:14 +0000
Message-ID: <169544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169544
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wasmtime 0.36.0 does not yet include https://github.com/bytecodealliance/wasmtime/pull/4022/commits/b1dfe5835a74662f46bb57e656648df79061e0fa, so darwin as a full platform cannot be enabled yet.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/169544
base-commit: b871e84bdf6b4dbfec0973db1d91c924a20f75c9

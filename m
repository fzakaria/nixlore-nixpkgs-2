From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?stdenv:_let_aarch64_use_gcc_=E2=89=A510?=
Date: Sun, 03 Jan 2021 10:26:39 +0000
Message-ID: <108305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108305
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Nixpkgs upgraded to gcc 10 in https://github.com/NixOS/nixpkgs/pull/89793. Unfortunately, there were [issues](https://github.com/NixOS/nixpkgs/commit/22f1c746dfbd9f83f63002f5ad79bc48dec21189) with aarch64 so aarch64 still uses gcc 9.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108305

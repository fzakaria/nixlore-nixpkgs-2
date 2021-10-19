From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_python3Packages.afdko:_disable_broken_test_after_uf?= =?utf-8?q?onormalizer-0.6.1_=E2=80=A6?=
Date: Tue, 19 Oct 2021 15:52:41 +0000
Message-ID: <142230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142230
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…update

Upstream confirmed test failure is benign and needs to update test output.
Let's unbreak staging-next build by disabling test.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142230
base-commit: 01df3cd7dda0b22c056f15e22a690edb1040345a

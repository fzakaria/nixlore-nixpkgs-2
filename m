From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libnatpmp: fix install
Date: Mon, 26 Jun 2023 10:17:07 +0000
Message-ID: <239903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239903
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Import an upstream patch (which actually predates 2023-04-23!) to install natpmp_declspec.h, so that users of this library can be built.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/239903
base-commit: 52e5e2b29f02a3f41aa4ec4b0671d8559467c1fe

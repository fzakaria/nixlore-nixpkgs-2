From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-22.05] openssl_3: enable KTLS only on Linux
Date: Wed, 02 Nov 2022 08:31:01 +0000
Message-ID: <199129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199129
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes build on *-darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/199129
base-commit: c9a1090e19f93cb30c205682aab2d0989f8de91f

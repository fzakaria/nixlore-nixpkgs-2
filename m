From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nrfutil: python37Packages -> python3Packages
Date: Fri, 12 Feb 2021 12:17:01 +0000
Message-ID: <112894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112894
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clean up build so it tracks latest python3Packages,
instead of being pinned to python37Packages.

Nrfutil builds and works fine with python38 on Darwin and Linux.

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112894
base-commit: b4f237643429515c3b1cd537a180ca43b004da43

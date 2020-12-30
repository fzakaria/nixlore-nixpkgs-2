From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yarn2nix: Handle codeload.github.com tarballs
Date: Wed, 30 Dec 2020 17:19:58 +0000
Message-ID: <107979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107979
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was submitted originally in https://github.com/nix-community/yarn2nix/pull/130


I find it very confusing, that there is a yarn2nix repo in the nix-community project and the same code is duplicated inside nixpkgs. Especially if these code bases diverge, Maybe it would be cooler to have them in just one location (nixpkgs?)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107979
base-commit: 7699bf12fdb160b50bfce74be49c5b28ca9f899c

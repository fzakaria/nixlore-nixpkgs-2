From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fs2-knossos: init at 0.14.3
Date: Thu, 08 Jun 2023 13:17:43 +0000
Message-ID: <236650.patch.808230e172a8@nixpkgs.nixlore.dev>
In-Reply-To: <236650@nixpkgs.nixlore.dev>
References: <236650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236650/commits/808230e172a850be5398cc61f2c7331b7db35805
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/fs2-knossos/default.nix  |  133 +
 pkgs/games/fs2-knossos/package.json |   34 +
 pkgs/games/fs2-knossos/update.sh    |   36 +
 pkgs/games/fs2-knossos/yarn.lock    | 3327 ++++++++++++++++++++++++
 pkgs/games/fs2-knossos/yarn.nix     | 3677 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |    2 +
 6 files changed, 7209 insertions(+)
 create mode 100644 pkgs/games/fs2-knossos/default.nix
 create mode 100644 pkgs/games/fs2-knossos/package.json
 create mode 100755 pkgs/games/fs2-knossos/update.sh
 create mode 100644 pkgs/games/fs2-knossos/yarn.lock
 create mode 100644 pkgs/games/fs2-knossos/yarn.nix

[nixlore: this patch is 399278 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/games/fs2-knossos/default.nix b/pkgs/games/fs2-knossos/default.nix
diff --git a/pkgs/games/fs2-knossos/package.json b/pkgs/games/fs2-knossos/package.json
diff --git a/pkgs/games/fs2-knossos/update.sh b/pkgs/games/fs2-knossos/update.sh
diff --git a/pkgs/games/fs2-knossos/yarn.lock b/pkgs/games/fs2-knossos/yarn.lock
diff --git a/pkgs/games/fs2-knossos/yarn.nix b/pkgs/games/fs2-knossos/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/808230e172a850be5398cc61f2c7331b7db35805.patch

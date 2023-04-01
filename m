From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm-lock-export: init at 0.4.0
Date: Sat, 01 Apr 2023 13:40:41 +0000
Message-ID: <224216.patch.ffcfd3faa5a9@nixpkgs.nixlore.dev>
In-Reply-To: <224216@nixpkgs.nixlore.dev>
References: <224216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224216/commits/ffcfd3faa5a932c17cc33081f17d8241c544d85d
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web/pnpm-lock-export/default.nix          |   31 +
 .../web/pnpm-lock-export/package-lock.json    | 9847 +++++++++++++++++
 .../web/pnpm-lock-export/update.sh            |   47 +
 pkgs/top-level/all-packages.nix               |    2 +
 4 files changed, 9927 insertions(+)
 create mode 100644 pkgs/development/web/pnpm-lock-export/default.nix
 create mode 100644 pkgs/development/web/pnpm-lock-export/package-lock.json
 create mode 100755 pkgs/development/web/pnpm-lock-export/update.sh

[nixlore: this patch is 380914 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/web/pnpm-lock-export/default.nix b/pkgs/development/web/pnpm-lock-export/default.nix
diff --git a/pkgs/development/web/pnpm-lock-export/package-lock.json b/pkgs/development/web/pnpm-lock-export/package-lock.json
diff --git a/pkgs/development/web/pnpm-lock-export/update.sh b/pkgs/development/web/pnpm-lock-export/update.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ffcfd3faa5a932c17cc33081f17d8241c544d85d.patch

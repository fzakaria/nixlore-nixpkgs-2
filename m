From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ariang: 1.3.4 -> 1.3.5
Date: Tue, 09 May 2023 20:18:08 +0000
Message-ID: <230944.patch.8f7fa64c578b@nixpkgs.nixlore.dev>
In-Reply-To: <230944@nixpkgs.nixlore.dev>
References: <230944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230944/commits/8f7fa64c578be70f4ddf0e69b8383b07b7d100dc
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/ariang/default.nix          |    38 +-
 pkgs/servers/ariang/node-composition.nix |    17 -
 pkgs/servers/ariang/node-deps.nix        | 10503 ---------------------
 pkgs/servers/ariang/update.sh            |    29 -
 4 files changed, 10 insertions(+), 10577 deletions(-)
 delete mode 100644 pkgs/servers/ariang/node-composition.nix
 delete mode 100644 pkgs/servers/ariang/node-deps.nix
 delete mode 100755 pkgs/servers/ariang/update.sh

[nixlore: this patch is 408038 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/ariang/default.nix b/pkgs/servers/ariang/default.nix
diff --git a/pkgs/servers/ariang/node-composition.nix b/pkgs/servers/ariang/node-composition.nix
diff --git a/pkgs/servers/ariang/node-deps.nix b/pkgs/servers/ariang/node-deps.nix
diff --git a/pkgs/servers/ariang/update.sh b/pkgs/servers/ariang/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/8f7fa64c578be70f4ddf0e69b8383b07b7d100dc.patch

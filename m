From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vinyl-cache: 9.1.0 -> 9.1.1
Date: Sun, 13 Dec 2026 01:07:27 +0000
Message-ID: <601623.patch.624047f18e39@nixpkgs.nixlore.dev>
In-Reply-To: <601623@nixpkgs.nixlore.dev>
References: <601623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601623/commits/624047f18e39d78841b61a4551678ef1e59df1c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/vinyl-cache/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/vinyl-cache/default.nix b/pkgs/servers/vinyl-cache/default.nix
index f0d17166e944..23e5c948366f 100644
--- a/pkgs/servers/vinyl-cache/default.nix
+++ b/pkgs/servers/vinyl-cache/default.nix
@@ -147,7 +147,7 @@ in
 {
   # EOL date not announced yet
   vinyl-cache_9 = generic {
-    version = "9.1.0";
-    hash = "sha256-OECgbdDNIS/R477riwhtvXw1yjHP4ZYv4lhjY6Y0EKo=";
+    version = "9.1.1";
+    hash = "sha256-aXz4DpPXvRB/Q7s+ntLxfg61bm6qP0rEtMUe7+oAgWA=";
   };
 }

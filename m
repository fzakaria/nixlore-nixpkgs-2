From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse-lts: 26.8.53.10-lts -> 26.8.64.6-lts
Date: Mon, 14 Dec 2026 03:13:40 +0000
Message-ID: <602166.patch.972bbcb8a6d6@nixpkgs.nixlore.dev>
In-Reply-To: <602166@nixpkgs.nixlore.dev>
References: <602166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602166/commits/972bbcb8a6d6ccc9b21446b7579a8ca904d162ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/lts.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/lts.nix b/pkgs/by-name/cl/clickhouse/lts.nix
index c4528d31ad70..477efaa21b39 100644
--- a/pkgs/by-name/cl/clickhouse/lts.nix
+++ b/pkgs/by-name/cl/clickhouse/lts.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "26.8.53.10-lts";
-  rev = "cb5e492e954c7689d2eb953a3a8665c160d8ac37";
-  hash = "sha256-jaX25FSP6/j4s9mkGUCoWsAWFMGcyiYKPZq2ejmclMs=";
+  version = "26.8.64.6-lts";
+  rev = "a0a6baa08efd71dda7f457189229c2bc4a385d99";
+  hash = "sha256-jpuu+Xn+iHa6fw3K7jIMOyQ9OLdgFRxciUgsPFhlnwY=";
   lts = true;
 }

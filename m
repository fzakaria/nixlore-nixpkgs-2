From: "Masanori Ogino" <167209+omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kramdown-rfc2629: 1.4.1 -> 1.4.2
Date: Sun, 18 Apr 2021 09:58:50 +0000
Message-ID: <119782.patch.908b4c61b963@nixpkgs.nixlore.dev>
In-Reply-To: <119782@nixpkgs.nixlore.dev>
References: <119782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119782/commits/908b4c61b963cac62e0789aa8180e97a1ed22f0c
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Masanori Ogino <167209+omasanori@users.noreply.github.com>
---
 pkgs/top-level/ruby-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index 594e66f598d9..0866fcad4630 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -1280,10 +1280,10 @@
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1p1iviq8q9za2hg0vqyrarrc3mqfskgp7spxp37xj0kl3g89vswq";
+      sha256 = "1nw1gscax8zsv1m682h9f8vys26385nrwpkbigiifs5bsz6272rk";
       type = "gem";
     };
-    version = "1.4.1";
+    version = "1.4.2";
   };
   libv8 = {
     groups = ["default"];

From: "Andriyansyah Nurrachman" <58850480+LazyGeniusMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fusuma: 1.3.0 -> 2.4.1 (gemset.nix)
Date: Sat, 10 Sep 2022 16:06:55 +0000
Message-ID: <190696.patch.35a603a23886@nixpkgs.nixlore.dev>
In-Reply-To: <190696@nixpkgs.nixlore.dev>
References: <190696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190696/commits/35a603a238869503cfa0edee8b3c7d4c09c89b5a
X-GitHub-Login: LazyGeniusMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fusuma/gemset.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/fusuma/gemset.nix b/pkgs/tools/inputmethods/fusuma/gemset.nix
index 87e0ae14da8c..042ba614c76d 100644
--- a/pkgs/tools/inputmethods/fusuma/gemset.nix
+++ b/pkgs/tools/inputmethods/fusuma/gemset.nix
@@ -4,9 +4,9 @@
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "150jc8jyqj3w4k13lf1ihqmm2sld1yawp4jwnf43jixnc9rmzx6f";
+      sha256 = "0rq64grp98w7msjmj24hlxy1jqzqn96r81x4z09aq2v532cgqy4f";
       type = "gem";
     };
-    version = "1.3.0";
+    version = "2.4.1";
   };
 }

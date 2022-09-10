From: "Andriyansyah Nurrachman" <58850480+LazyGeniusMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fusuma: 1.3.0 -> 2.4.1 (Gemfile.lock)
Date: Sat, 10 Sep 2022 16:06:54 +0000
Message-ID: <190696.patch.8b6057dd9a5e@nixpkgs.nixlore.dev>
In-Reply-To: <190696@nixpkgs.nixlore.dev>
References: <190696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190696/commits/8b6057dd9a5eb8ee218f773eec928b4ab21aef9e
X-GitHub-Login: LazyGeniusMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fusuma/Gemfile.lock | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/fusuma/Gemfile.lock b/pkgs/tools/inputmethods/fusuma/Gemfile.lock
index 1ca313c6cd54..3fe5caa3132c 100644
--- a/pkgs/tools/inputmethods/fusuma/Gemfile.lock
+++ b/pkgs/tools/inputmethods/fusuma/Gemfile.lock
@@ -1,13 +1,13 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    fusuma (1.3.0)
+    fusuma (2.4.1)
 
 PLATFORMS
   ruby
 
 DEPENDENCIES
-  fusuma
+  fusuma (= 2.4.1)
 
 BUNDLED WITH
    2.1.4

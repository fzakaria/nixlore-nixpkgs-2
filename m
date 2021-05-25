From: "wearemnr" <wearemnr@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] maintainer-list.nix: Fix whitespaces
Date: Tue, 25 May 2021 15:26:05 +0000
Message-ID: <124393.patch.33a708bef7f7@nixpkgs.nixlore.dev>
In-Reply-To: <124393@nixpkgs.nixlore.dev>
References: <124393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124393/commits/33a708bef7f7d97cc8c3a0708e72b2f18c37a0fa
X-GitHub-Login: wearemnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index baaec2ef0b1a..e85e0b47b524 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11557,25 +11557,13 @@
     github = "zupo";
     githubId = 311580;
   };
-<<<<<<< HEAD
-   wearemnr = {                                                                     
-     name = "wearemnr"; 
-     email = "wearemnr@pm.me";
-     github = "wearemnr";        
-     githubId = 84216991;
-     keys = [{
-       longkeyid = "rsa4096/0x57ACCBC2EF186569";
-       fingerprint = "8446 8A86 646F CEAA 9FA2  B823 57AC CBC2 EF18 6569";
-     }];
-=======
   wearemnr = {                                                                     
-    name = "wearemnr"; 
+    name = "wearemnr";
     email = "wearemnr@pm.me";
-    github = "wearemnr";        
+    github = "wearemnr";
     githubId = 84216991;
     keys = [{
       longkeyid = "rsa4096/0x57ACCBC2EF186569";
       fingerprint = "8446 8A86 646F CEAA 9FA2  B823 57AC CBC2 EF18 6569";
     }];
->>>>>>> 6c60eaa2 (maintainer-list.nix: Removed whitespaces)
 }

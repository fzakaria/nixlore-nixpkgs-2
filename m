From: "wearemnr" <wearemnr@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] maintainer-list.nix: Removed whitespaces
Date: Tue, 25 May 2021 15:26:03 +0000
Message-ID: <124393.patch.5ad3d7fd7b3f@nixpkgs.nixlore.dev>
In-Reply-To: <124393@nixpkgs.nixlore.dev>
References: <124393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124393/commits/5ad3d7fd7b3fb600348dce24314577f3c6bb6865
X-GitHub-Login: wearemnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a83515fe26e1..4bf58393df30 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11558,12 +11558,12 @@
     githubId = 311580;
   };
    wearemnr = {                                                                     
-     name = "wearemnr";                                                             
-     email = "wearemnr@pm.me";                                           
-     github = "wearemnr";                                                           
-     githubId = 84216991;                                                         
-     keys = [{                                                                   
-       longkeyid = "rsa4096/0x57ACCBC2EF186569";                                 
-       fingerprint = "8446 8A86 646F CEAA 9FA2  B823 57AC CBC2 EF18 6569";       
+     name = "wearemnr"; 
+     email = "wearemnr@pm.me";
+     github = "wearemnr";        
+     githubId = 84216991;
+     keys = [{
+       longkeyid = "rsa4096/0x57ACCBC2EF186569";
+       fingerprint = "8446 8A86 646F CEAA 9FA2  B823 57AC CBC2 EF18 6569";
      }];
 }

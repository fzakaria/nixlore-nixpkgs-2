From: "s1341" <s1341@github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] grap: get rid of trailing whitespace
Date: Tue, 23 Feb 2021 14:46:22 +0000
Message-ID: <114129.patch.be92c180e63f@nixpkgs.nixlore.dev>
In-Reply-To: <114129@nixpkgs.nixlore.dev>
References: <114129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114129/commits/be92c180e63f7600ea1674b48a45de4d6d951097
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f962edd8b906..ad9b80c4e417 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36389,7 +36389,7 @@ with pkgs;
   };
 
   grap = callPackage ../tools/security/grap { };
-  
+ 
   gravit = callPackage ../applications/science/astronomy/gravit { };
 
   golly = callPackage ../applications/science/misc/golly {

From: "s1341" <s1341@github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] grap: really get rid of trailing whitespace
Date: Tue, 23 Feb 2021 14:46:23 +0000
Message-ID: <114129.patch.9e13117ce7f1@nixpkgs.nixlore.dev>
In-Reply-To: <114129@nixpkgs.nixlore.dev>
References: <114129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114129/commits/9e13117ce7f18e61eb6f43c6bf5a5b2371d39c74
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad9b80c4e417..f24967044790 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36389,7 +36389,7 @@ with pkgs;
   };
 
   grap = callPackage ../tools/security/grap { };
- 
+
   gravit = callPackage ../applications/science/astronomy/gravit { };
 
   golly = callPackage ../applications/science/misc/golly {

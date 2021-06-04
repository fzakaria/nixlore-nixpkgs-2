From: "Roosembert Palacios" <roosemberth@posteo.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update my maintainer information
Date: Fri, 04 Jun 2021 13:05:14 +0000
Message-ID: <125667.patch.438a1b194024@nixpkgs.nixlore.dev>
In-Reply-To: <125667@nixpkgs.nixlore.dev>
References: <125667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125667/commits/438a1b194024576c02db19dabb4bb18619e6fc5b
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous email account no longer exists.

Signed-off-by: Roosembert Palacios <roosemberth@posteo.ch>
---
 maintainers/maintainer-list.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a4d133b36437..6572d6b9914e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8778,10 +8778,14 @@
     }];
   };
   roosemberth = {
-    email = "roosembert.palacios+nixpkgs@gmail.com";
+    email = "roosembert.palacios+nixpkgs@posteo.ch";
     github = "roosemberth";
     githubId = 3621083;
     name = "Roosembert (Roosemberth) Palacios";
+    keys = [{
+      longkeyid = "rsa2048/0xCAAAECE5C2242BB7";
+      fingerprint = "78D9 1871 D059 663B 6117  7532 CAAA ECE5 C224 2BB7";
+    }];
   };
   rople380 = {
     name = "rople380";

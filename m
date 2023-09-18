From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] team-list.nix: grammar
Date: Mon, 18 Sep 2023 14:32:06 +0000
Message-ID: <255905.patch.fca4826dcd39@nixpkgs.nixlore.dev>
In-Reply-To: <255905@nixpkgs.nixlore.dev>
References: <255905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255905/commits/fca4826dcd399813f85b61fec1442c781e345759
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Silvan Mosberger <github@infinisil.com>
---
 maintainers/team-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 86673fece431..6b90ce30588b 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -654,7 +654,7 @@ with lib.maintainers; {
       infinisil
       roberth
     ];
-    scope = "Maintain Nixpkgs module system";
+    scope = "Maintain the Nixpkgs module system.";
     shortName = "Module system";
     enableFeatureFreezePing = true;
   };

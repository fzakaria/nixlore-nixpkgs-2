From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/modules/hardware/ckb-next: Add superherointj as maintainer
Date: Wed, 29 Jun 2022 13:53:04 +0000
Message-ID: <179573.patch.51e9080f44d8@nixpkgs.nixlore.dev>
In-Reply-To: <179573@nixpkgs.nixlore.dev>
References: <179573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179573/commits/51e9080f44d87286dc78c4d6b5714555a4b94968
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/ckb-next.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/ckb-next.nix b/nixos/modules/hardware/ckb-next.nix
index 36dbc10e03dc..751ed663aab5 100644
--- a/nixos/modules/hardware/ckb-next.nix
+++ b/nixos/modules/hardware/ckb-next.nix
@@ -48,6 +48,6 @@ in
     };
 
     meta = {
-      maintainers = with lib.maintainers; [ ];
+      maintainers = with lib.maintainers; [ superherointj ];
     };
   }

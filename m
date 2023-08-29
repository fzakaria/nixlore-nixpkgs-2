From: "Kiran Ostrolenk" <kiran@ostrolenk.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: update CardboardTurkey's email and key
Date: Tue, 29 Aug 2023 20:31:23 +0000
Message-ID: <252209.patch.18fe320058a7@nixpkgs.nixlore.dev>
In-Reply-To: <252209@nixpkgs.nixlore.dev>
References: <252209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252209/commits/18fe320058a7ae3e4ca71762e09ccee50239740a
X-GitHub-Login: CardboardTurkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7e2f4a9f6494f..bd17587a854bb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2732,9 +2732,12 @@
   };
   CardboardTurkey = {
     name = "Kiran Ostrolenk";
-    email = "kostrolenk@gmail.com";
+    email = "kiran@ostrolenk.co.uk";
     github = "CardboardTurkey";
     githubId = 34030186;
+    keys = [{
+      fingerprint = "8BC7 74E4 A2EC 7507 3B61  A647 0BBB 1C8B 1C36 39EE";
+    }];
   };
   carlosdagos = {
     email = "m@cdagostino.io";

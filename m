From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers.ShamrockLee: renew information
Date: Sat, 20 May 2023 02:35:48 +0000
Message-ID: <232924.patch.ebbd3bdfa871@nixpkgs.nixlore.dev>
In-Reply-To: <232924@nixpkgs.nixlore.dev>
References: <232924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232924/commits/ebbd3bdfa871f30fd943aa58f0d54b69f6a8112b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change the name to my legal name (Yueh-Shun Li).
Add email address and Matrix ID.
Sort attributes in alphabetical order.
---
 maintainers/maintainer-list.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9d5f3e608292..bec0865f28b1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14318,9 +14318,11 @@
     name = "Scott Hamilton";
   };
   ShamrockLee = {
-    name = "Shamrock Lee";
+    email = "shamrocklee@posteo.net";
     github = "ShamrockLee";
     githubId = 44064051;
+    matrix = "@shamrocklee:matrix.org";
+    name = "Yueh-Shun Li";
   };
   shanesveller = {
     email = "shane@sveller.dev";

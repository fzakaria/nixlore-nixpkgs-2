From: "Daniel Baker" <daniel.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] fix maintainer githubId
Date: Mon, 24 Oct 2022 13:41:52 +0000
Message-ID: <197551.patch.33a6b4a2024d@nixpkgs.nixlore.dev>
In-Reply-To: <197551@nixpkgs.nixlore.dev>
References: <197551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197551/commits/33a6b4a2024d85d1792859039d0ad2bc500ce946
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f580f4d9049f..d5aeceb8244e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3459,7 +3459,7 @@
   djacu = {
     email = "daniel.n.baker@gmail.com";
     github = "djacu";
-    githubId = "7043297";
+    githubId = 7043297;
     name = "Daniel Baker";
   };
   djanatyn = {

From: "Emelie Graven" <emelie@graven.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Add missing semicolons
Date: Wed, 15 Dec 2021 15:24:00 +0000
Message-ID: <150860.patch.da2dd3b46577@nixpkgs.nixlore.dev>
In-Reply-To: <150860@nixpkgs.nixlore.dev>
References: <150860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150860/commits/da2dd3b4657763001637ca3860f9e9d503c9e241
X-GitHub-Login: chgrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ae117786914e..37bdf4d418e2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3293,15 +3293,15 @@
     name = "embr";
   };
   emgrav = {
-    name = "Emelie Graven"
+    name = "Emelie Graven";
     email = "emelie@graven.dev";
-    matrix = "@emelie:graven.dev"
+    matrix = "@emelie:graven.dev";
     keys = [{
       longkeyid = "ed25519/0x9DEBB56FE610BAD1";
       fingerprint = "16D3 6E7B FBB0 0641 BBF6  574D 9DEB B56F E610 BAD1";
     }];
     github = "emgrav";
-    githubId = "614975"
+    githubId = "614975";
   };
   emily = {
     email = "nixpkgs@emily.moe";

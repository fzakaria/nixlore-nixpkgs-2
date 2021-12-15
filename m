From: "Emelie Graven" <emelie@graven.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fix githubId type
Date: Wed, 15 Dec 2021 15:24:01 +0000
Message-ID: <150860.patch.46279bc06883@nixpkgs.nixlore.dev>
In-Reply-To: <150860@nixpkgs.nixlore.dev>
References: <150860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150860/commits/46279bc0688389b8aee8cb9d3a17b8c50b0eabc7
X-GitHub-Login: chgrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 37bdf4d418e2..3eed08708a44 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3301,7 +3301,7 @@
       fingerprint = "16D3 6E7B FBB0 0641 BBF6  574D 9DEB B56F E610 BAD1";
     }];
     github = "emgrav";
-    githubId = "614975";
+    githubId = 614975;
   };
   emily = {
     email = "nixpkgs@emily.moe";

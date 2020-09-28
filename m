From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: fix incorrect attribute githubId for justinlovinger
Date: Mon, 28 Sep 2020 00:20:24 +0000
Message-ID: <98978.patch.33ea2bb6b588@nixpkgs.nixlore.dev>
In-Reply-To: <98978@nixpkgs.nixlore.dev>
References: <98978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98978/commits/33ea2bb6b588249cd28fab2b74eb2b9261a96490
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b8b8a2d9c7e..2c6a06ff0102 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4265,7 +4265,7 @@
   justinlovinger = {
     email = "git@justinlovinger.com";
     github = "JustinLovinger";
-    githubID = 7183441;
+    githubId = 7183441;
     name = "Justin Lovinger";
   };
   justinwoo = {

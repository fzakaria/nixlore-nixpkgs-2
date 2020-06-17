From: "Tim Zook" <tim@zookatron.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sublime-merge-dev: 2011 -> 2022
Date: Wed, 17 Jun 2020 18:19:52 +0000
Message-ID: <90685.patch.228cd7fbd70d@nixpkgs.nixlore.dev>
In-Reply-To: <90685@nixpkgs.nixlore.dev>
References: <90685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90685/commits/228cd7fbd70d1ad6c17f18273d6e25385fa14c76
X-GitHub-Login: zookatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/version-management/sublime-merge/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/sublime-merge/default.nix b/pkgs/applications/version-management/sublime-merge/default.nix
index a8fb944319cc..7a0c0d1f1edd 100644
--- a/pkgs/applications/version-management/sublime-merge/default.nix
+++ b/pkgs/applications/version-management/sublime-merge/default.nix
@@ -9,8 +9,8 @@ in {
   } {};
 
   sublime-merge-dev = common {
-    buildVersion = "2011";
-    sha256 = "0r5qqappaiicc4srk08az2vx42m7b6a75yn2ji5pv4w4085hlrzp";
+    buildVersion = "2022";
+    sha256 = "0fhxz6nx24wbspn7vfli3pvfv6fdbd591m619pvivig3scpidj61";
     dev = true;
   } {};
 }

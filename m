From: "ThePixelCode" <72231627+thepixelcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add thepixelcode
Date: Tue, 12 Sep 2023 00:48:14 +0000
Message-ID: <254645.patch.c8de06e4a4ed@nixpkgs.nixlore.dev>
In-Reply-To: <254645@nixpkgs.nixlore.dev>
References: <254645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254645/commits/c8de06e4a4ededbd7497ca6872c8e2785a919172
X-GitHub-Login: ThePixelCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5c15b501cbad..aac4f4fe42d3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17112,6 +17112,15 @@
     github = "thenonameguy";
     githubId = 2217181;
   };
+  thepixelcode = {
+    email = "thepixelcode@duck.com";
+    name = "Samuel B.";
+    github = "ThePixelCode";
+    githubId = 72231627;
+    keys = [{
+      fingerprint = "1EF0 5842 E1A3 0B5E 8BC7  9C45 5857 82E5 A293 CE70";
+    }];
+  };
   therealansh = {
     email = "tyagiansh23@gmail.com";
     github = "therealansh";

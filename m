From: "benwis" <ben@celcyon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add benwis
Date: Sun, 19 Mar 2023 21:01:26 +0000
Message-ID: <222083.patch.e3bd0c52861f@nixpkgs.nixlore.dev>
In-Reply-To: <222083@nixpkgs.nixlore.dev>
References: <222083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222083/commits/e3bd0c52861fddc908aa2b06057884b40c598452
X-GitHub-Login: benwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cdf361cb60d8..7637873d23b3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1845,6 +1845,12 @@
     githubId = 75972;
     name = "Ben Booth";
   };
+  benwis = {
+    name = "Ben Wishovich";
+    email = "ben@benw.is";
+    github = "benwis";
+    githubId = 6953353;
+  };
   berberman = {
     email = "berberman@yandex.com";
     matrix = "@berberman:mozilla.org";

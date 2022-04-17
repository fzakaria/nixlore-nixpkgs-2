From: "Charlie Collard" <charlie.collard@marshmallow.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.datasette-leaflet: add bspammer as maintainer
Date: Sun, 17 Apr 2022 08:25:51 +0000
Message-ID: <169025.patch.260e8a5b639d@nixpkgs.nixlore.dev>
In-Reply-To: <169025@nixpkgs.nixlore.dev>
References: <169025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169025/commits/260e8a5b639d7d851b91ce57d61d0d8ee7afb199
X-GitHub-Login: charlie-collard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2f21f2192741..94e4f1166658 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1722,6 +1722,12 @@
     githubId = 200617;
     name = "Ben Sima";
   };
+  bspammer = {
+    name = "Charlie Collard";
+    email = "charliecollard0@gmail.com";
+    github = "bspammer";
+    githubId = 11244353;
+  };
   bstrik = {
     email = "dutchman55@gmx.com";
     github = "bstrik";

From: "Andrei Hava" <andrei.hava@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add devpikachu
Date: Sat, 24 Jun 2023 20:40:51 +0000
Message-ID: <239637.patch.7deb6489e981@nixpkgs.nixlore.dev>
In-Reply-To: <239637@nixpkgs.nixlore.dev>
References: <239637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239637/commits/7deb6489e98160f73e630c7ee2d3378d4ea06c5c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index abe76b03720f..0dd36f76c687 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3883,6 +3883,13 @@
     githubId = 17111639;
     name = "Devin Singh";
   };
+  devpikachu = {
+    email = "andrei.hava@proton.me";
+    matrix = "@andrei:matrix.detpikachu.dev";
+    github = "devpikachu";
+    githubId = 30475873;
+    name = "Andrei Hava";
+  };
   devusb = {
     email = "mhelton@devusb.us";
     github = "devusb";

From: "David Yamnitsky" <david@yamnitsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add nitsky
Date: Thu, 01 Jul 2021 14:27:20 +0000
Message-ID: <128889.patch.3704c86d1509@nixpkgs.nixlore.dev>
In-Reply-To: <128889@nixpkgs.nixlore.dev>
References: <128889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128889/commits/3704c86d15099ae431ac6e1c5e4c4d84b3fac543
X-GitHub-Login: nitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ef102e3a7a3d..974f44f0fabe 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7608,6 +7608,12 @@
       fingerprint = "B956 C6A4 22AF 86A0 8F77  A8CA DE3B ADFE CD31 A89D";
     }];
   };
+  nitsky = {
+    name = "nitsky";
+    email = "492793+nitsky@users.noreply.github.com";
+    github = "nitsky";
+    githubId = 492793;
+  };
   nkpvk = {
     email = "niko.pavlinek@gmail.com";
     github = "nkpvk";

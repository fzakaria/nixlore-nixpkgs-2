From: "Zeke Stephens" <zekestephens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add myself as a maintainer for future packages
Date: Fri, 02 Oct 2020 01:15:42 +0000
Message-ID: <99350.patch.12f1fb7a3a84@nixpkgs.nixlore.dev>
In-Reply-To: <99350@nixpkgs.nixlore.dev>
References: <99350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99350/commits/12f1fb7a3a8425a2154d5f85c0a1159e90795b35
X-GitHub-Login: zekestephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 33e34fbab333..e06e2d31d74d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9716,4 +9716,10 @@
       fingerprint = "D446 E58D 87A0 31C7 EC15  88D7 B461 2924 45C6 E696";
     }];
   };
+  wenngle = {
+    name = "Zeke Stephens";
+    email = "zekestephens@gmail.com";
+    github = "wenngle";
+    githubId = 63376671;
+  };
 }

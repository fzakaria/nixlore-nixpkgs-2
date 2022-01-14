From: "andreoss" <andreoss@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] maintainers: add andreoss
Date: Fri, 14 Jan 2022 20:49:33 +0000
Message-ID: <155036.patch.1e11b3b5c61f@nixpkgs.nixlore.dev>
In-Reply-To: <155036@nixpkgs.nixlore.dev>
References: <155036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155036/commits/1e11b3b5c61fa4f5eb375ecd8997858195e9fca1
X-GitHub-Login: andreoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 43df157cd9b3..8c9015cee364 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13641,4 +13641,14 @@
       fingerprint = "3586 3350 BFEA C101 DB1A 4AF0 1F81 112D 62A9 ADCE";
     }];
   };
+  andreoss = {
+    name = "andreoss";
+    email = "andreoss@sdf.org";
+    github = "andreoss";
+    githubId = 49783909;
+    keys = [{
+      longkeyid = "rsa3072/0x2DB39B412CDF97C7";
+      fingerprint = "DC8C DAFD 4571 C1BA A867  09D6 2DB3 9B41 2CDF 97C7";
+    }];
+  };
 }

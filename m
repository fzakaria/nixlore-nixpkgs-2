From: =?utf-8?q?=C3=81tila_Saraiva?= <atilasaraiva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add atila
Date: Sat, 05 Feb 2022 21:10:24 +0000
Message-ID: <158278.patch.b8c6a8bd5664@nixpkgs.nixlore.dev>
In-Reply-To: <158278@nixpkgs.nixlore.dev>
References: <158278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158278/commits/b8c6a8bd5664dc08834fde414bc15060b2363662
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8fdbc385d9b7..b727110ac129 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13823,5 +13823,11 @@
       longkeyid = "rsa4096/0x1F81112D62A9ADCE";
       fingerprint = "3586 3350 BFEA C101 DB1A 4AF0 1F81 112D 62A9 ADCE";
     }];
+    atila = {
+      name = "Átila Saraiva";
+      email = "atilasaraiva@gmail.com";
+      github = "AtilaSaraiva";
+      githubId = 29521461;
+    };
   };
 }

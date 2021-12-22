From: "Harley Wiltzer" <harley.wiltzer@mail.mcgill.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add harwiltz
Date: Wed, 22 Dec 2021 19:46:19 +0000
Message-ID: <151819.patch.00762c14d6dc@nixpkgs.nixlore.dev>
In-Reply-To: <151819@nixpkgs.nixlore.dev>
References: <151819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151819/commits/00762c14d6dc7323e3e38502568bb80a1798dfb9
X-GitHub-Login: harwiltz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7dab3223c3cc..4a30f2815336 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13432,4 +13432,14 @@
     github = "PhilippWoelfel";
     githubId = 19400064;
   };
+  harwiltz = {
+    name = "Harley Wiltzer";
+    email = "harley.wiltzer@mail.mcgill.ca";
+    github = "harwiltz";
+    githubId = 56648659;
+    keys = [{
+      longkeyid = "rsa2048/0xC1F6F58AAF3AB8E1";
+      fingerprint = "B405 F8E3 7504 8BB7 4456  88F9 C1F6 F58A AF3A B8E1";
+    }];
+  };
 }

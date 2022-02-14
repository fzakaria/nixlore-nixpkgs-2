From: "Sindre Devik" <sindre.devik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add maintainer
Date: Mon, 14 Feb 2022 18:21:47 +0000
Message-ID: <160021.patch.0a86745f45c6@nixpkgs.nixlore.dev>
In-Reply-To: <160021@nixpkgs.nixlore.dev>
References: <160021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160021/commits/0a86745f45c62a236ed0bade12d7e8a81c3dd05c
X-GitHub-Login: tusj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 61d1275442ff..3e560ecd7c48 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13894,4 +13894,10 @@
     github = "nigelgbanks";
     githubId = 487373;
   };
+  tusj = {
+    name = "Sindre Devik";
+    email = "sindre.devik@gmail.com";
+    github = "tusj";
+    githubId = 1783654;
+  };
 }

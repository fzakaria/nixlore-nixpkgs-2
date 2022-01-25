From: "Darren Gibson" <zarthross@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add zarthross
Date: Tue, 25 Jan 2022 00:36:59 +0000
Message-ID: <156637.patch.b066668dd36d@nixpkgs.nixlore.dev>
In-Reply-To: <156637@nixpkgs.nixlore.dev>
References: <156637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156637/commits/b066668dd36ddd8cce02dea48b71a9b2471143bb
X-GitHub-Login: zarthross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9d1d35f01c4c..24b610e139a8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13777,4 +13777,10 @@
       fingerprint = "3586 3350 BFEA C101 DB1A 4AF0 1F81 112D 62A9 ADCE";
     }];
   };
+  zarthross = {
+    name = "Darren Gibson";
+    email = "zarthross@gmail.com";
+    github = "zarthross";
+    githubId = 1111592;
+  };
 }

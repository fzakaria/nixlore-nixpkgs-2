From: "exploitoverload" <me@exploitoverload.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add exploitoverload
Date: Thu, 06 Jul 2023 08:20:10 +0000
Message-ID: <241851.patch.2b89bab30644@nixpkgs.nixlore.dev>
In-Reply-To: <241851@nixpkgs.nixlore.dev>
References: <241851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241851/commits/2b89bab3064427407e9df8ac632544d5bcf80b7c
X-GitHub-Login: exploitoverload
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 616eadb95473..9e630b5b6b8f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5153,6 +5153,12 @@
       fingerprint = "FC1D 3E4F CBCA 80DF E870  6397 C811 6E3A 0C1C A76A";
     }];
   };
+  exploitoverload = {
+    email = "nix@exploitoverload.com";
+    github = "exploitoverload";
+    githubId = 99678549;
+    name = "Asier Armenteros";
+  };
   extends = {
     email = "sharosari@gmail.com";
     github = "ImExtends";

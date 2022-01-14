From: "Jonathan Dickinson" <oss@jonathan.dickinson.id>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mantainers: add jcdickinson
Date: Fri, 14 Jan 2022 01:53:00 +0000
Message-ID: <154972.patch.596e87531e3c@nixpkgs.nixlore.dev>
In-Reply-To: <154972@nixpkgs.nixlore.dev>
References: <154972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154972/commits/596e87531e3c3177f465c2f6fca0d504718c6c83
X-GitHub-Login: jcdickinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f1188327de50..804bfc151c02 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13666,4 +13666,15 @@
       fingerprint = "3586 3350 BFEA C101 DB1A 4AF0 1F81 112D 62A9 ADCE";
     }];
   };
+  jcdickinson = {
+    name = "Jonathan Dickinson";
+    email = "oss@jonathan.dickinson.id";
+    matrix = "@jonathan:dickinson.id";
+    github = "jcdickinson";
+    githubId = 522465;
+    keys = [{
+      longkeyid = "ed25519/509F0352FA9D7E45";
+      fingerprint = "4B01 D0E1 FC12 D8AF 737E  60A0 509F 0352 FA9D 7E45";
+    }];
+  };
 }

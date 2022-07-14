From: "Bogdan Burlacu" <bogdan.burlacu@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add foolnotion
Date: Thu, 14 Jul 2022 12:12:08 +0000
Message-ID: <181470.patch.2ba6470a2b4c@nixpkgs.nixlore.dev>
In-Reply-To: <181470@nixpkgs.nixlore.dev>
References: <181470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181470/commits/2ba6470a2b4ca91776cc033c7511c7495699273d
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bde4c69930e8..d7859522cd66 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4394,6 +4394,15 @@
     githubId = 34962634;
     name = "Gabriel Arazas";
   };
+  foolnotion = {
+    email = "bogdan.burlacu@pm.me";
+    github = "foolnotion";
+    githubId = 844222;
+    name = "Bogdan Burlacu";
+    keys = [{
+      fingerprint = "B722 6464 838F 8BDB 2BEA  C8C8 5B0E FDDF BA81 6105";
+    }];
+  };
   forkk = {
     email = "forkk@forkk.net";
     github = "Forkk";

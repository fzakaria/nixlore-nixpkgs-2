From: "Philipp Kosel" <pkosel@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add myself to maintainer list
Date: Sat, 28 Jan 2023 01:37:19 +0000
Message-ID: <213052.patch.5a445c057d7d@nixpkgs.nixlore.dev>
In-Reply-To: <213052@nixpkgs.nixlore.dev>
References: <213052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213052/commits/5a445c057d7d90cb27f508e0228f3aa959f6b1f6
X-GitHub-Login: pkosel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3f534813908c..583bc3a5fae8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11238,6 +11238,12 @@
     githubId = 610615;
     name = "Chih-Mao Chen";
   };
+  pkosel = {
+    name = "pkosel";
+    email = "philipp.kosel@gmail.com";
+    github = "pkosel";
+    githubId = 170943;
+  };
   plabadens = {
     name = "Pierre Labadens";
     email = "labadens.pierre+nixpkgs@gmail.com";

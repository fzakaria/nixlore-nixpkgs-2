From: "David Tchekachev" <contact@tchekda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add tchekda as maintainer
Date: Tue, 25 Jan 2022 17:41:09 +0000
Message-ID: <156740.patch.e02aeee7d078@nixpkgs.nixlore.dev>
In-Reply-To: <156740@nixpkgs.nixlore.dev>
References: <156740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156740/commits/e02aeee7d07866a80f90de330923a087049237df
X-GitHub-Login: Tchekda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a836de2aa65b..9820ad85e965 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11781,6 +11781,16 @@
     githubId = 66133083;
     name = "Tomas Bravo";
   };
+  tchekda = {
+    email = "contact@tchekda.fr";
+    github = "tchekda";
+    githubId = 23559888;
+    keys = [{
+      longkeyid = "rsa4096/0xD0A007EDA4EADA0F";
+      fingerprint = "44CE A8DD 3B31 49CD 6246  9D8F D0A0 07ED A4EA DA0F";
+    }];
+    name = "David Tchekachev";
+  };
   tckmn = {
     email = "andy@tck.mn";
     github = "tckmn";

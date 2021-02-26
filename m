From: "Kevin Mullins" <kevin@pnotequalnp.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add pnotequalnp
Date: Fri, 26 Feb 2021 11:43:51 +0000
Message-ID: <114459.patch.96dd54fc9e8c@nixpkgs.nixlore.dev>
In-Reply-To: <114459@nixpkgs.nixlore.dev>
References: <114459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114459/commits/96dd54fc9e8cf75fbc2baf16c806965a5217736e
X-GitHub-Login: pnotequalnp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 075d87b403f0..2b07c6a9c188 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7455,6 +7455,16 @@
     githubId = 11365056;
     name = "Kevin Liu";
   };
+  pnotequalnp = {
+    email = "kevin@pnotequalnp.com";
+    github = "pnotequalnp";
+    githubId = 46154511;
+    name = "Kevin Mullins";
+    keys = [{
+      longkeyid = "rsa4096/361820A45DB41E9A";
+      fingerprint = "2CD2 B030 BD22 32EF DF5A  008A 3618 20A4 5DB4 1E9A";
+    }];
+  };
   polyrod = {
     email = "dc1mdp@gmail.com";
     github = "polyrod";

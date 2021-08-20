From: =?utf-8?q?Fabian_George_Dr=C3=B6ge?= <fabian.g.droege@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] maintainer: add fabiangd
Date: Fri, 20 Aug 2021 01:11:58 +0000
Message-ID: <134916.patch.fc21dffa67a5@nixpkgs.nixlore.dev>
In-Reply-To: <134916@nixpkgs.nixlore.dev>
References: <134916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134916/commits/fc21dffa67a54db3cc7aa547828c570be4eba87d
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2e1efa65be99..77780db1b2d0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3477,6 +3477,12 @@
       fingerprint = "2F6C 930F D3C4 7E38 6AFA  4EB4 E23C D2DD 36A4 397F";
     }];
   };
+  fabiangd = {
+    email = "fabian.g.droege@gmail.com";
+    name = "Fabian G. Dröge";
+    github = "FabianGD";
+    githubId = 40316600;
+  };
   fabianhauser = {
     email = "fabian.nixos@fh2.ch";
     github = "fabianhauser";

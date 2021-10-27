From: =?utf-8?q?Johan_Sandstr=C3=B6m?= <loxley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add loxley
Date: Wed, 27 Oct 2021 21:07:20 +0000
Message-ID: <143226.patch.dbec41101435@nixpkgs.nixlore.dev>
In-Reply-To: <143226@nixpkgs.nixlore.dev>
References: <143226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143226/commits/dbec4110143559191578758ed9ae3ee564597f5b
X-GitHub-Login: loxley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1484e0156d56..fc38a71e1402 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6588,6 +6588,12 @@
       fingerprint = "5B93 9CFA E8FC 4D8F E07A  3AEA DFE1 D4A0 1733 7E2A";
     }];
   };
+  loxley = {
+    name = "loxley";
+    email = "linuxsysop+nix@gmail.com";
+    github = "loxley";
+    githubId = 837283;
+  };
   luis = {
     email = "luis.nixos@gmail.com";
     github = "Luis-Hebendanz";

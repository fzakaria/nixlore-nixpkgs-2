From: "vulcoes" <alan.gr993@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] add myself to maintainer-list.nix
Date: Wed, 24 Jun 2020 17:59:32 +0000
Message-ID: <91428.patch.f1687dd025f0@nixpkgs.nixlore.dev>
In-Reply-To: <91428@nixpkgs.nixlore.dev>
References: <91428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91428/commits/f1687dd025f01c28ec770994b119f1c3c1e5cf35
X-GitHub-Login: vulcoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 46ed766e0cf7..e8b92ff3c14f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8425,6 +8425,12 @@
     githubId = 7677567;
     name = "Victor SENE";
   };
+  vulcoes = {
+    email = "alan.gr993@gmail.com";
+    github = "vulcoes";
+    githubId = 3402003;
+    name = "mar";
+  };
   vyorkin = {
     email = "vasiliy.yorkin@gmail.com";
     github = "vyorkin";

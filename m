From: "caitlin" <caitlindavitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add CaitlinDavitt
Date: Thu, 22 Jun 2023 04:48:53 +0000
Message-ID: <239104.patch.8d745b523224@nixpkgs.nixlore.dev>
In-Reply-To: <239104@nixpkgs.nixlore.dev>
References: <239104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239104/commits/8d745b523224ab346668ae96b4927950f8ed848f
X-GitHub-Login: CaitlinDavitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f7c5ba0261d1..40fd278b50e5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2521,6 +2521,12 @@
       }
     ];
   };
+  CaitlinDavitt = {
+    email = "CaitlinDavitt@gmail.com";
+    github = "CaitlinDavitt";
+    githubId = 48105979;
+    name = "Caitlin Davitt";
+  };
   calavera = {
     email = "david.calavera@gmail.com";
     github = "calavera";

From: "Mario Hros" <git@reversity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add k3a
Date: Sat, 25 Jun 2022 20:30:08 +0000
Message-ID: <179082.patch.2c09ab4c6ed2@nixpkgs.nixlore.dev>
In-Reply-To: <179082@nixpkgs.nixlore.dev>
References: <179082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179082/commits/2c09ab4c6ed26814bef7eb893fbe51412196c707
X-GitHub-Login: k3a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4610d1f9a6c5..ed71324a6679 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6520,6 +6520,12 @@
     githubId = 66669;
     name = "Jeff Zellner";
   };
+  k3a = {
+    email = "git+nix@catmail.app";
+    name = "Mario Hros";
+    github = "k3a";
+    githubId = 966992;
+  };
   k4leg = {
     name = "k4leg";
     email = "python.bogdan@gmail.com";

From: "Skye" <me@skye.vg>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add vgskye
Date: Sat, 14 Oct 2023 07:36:55 +0000
Message-ID: <261006.patch.b6f4c16d0e56@nixpkgs.nixlore.dev>
In-Reply-To: <261006@nixpkgs.nixlore.dev>
References: <261006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261006/commits/b6f4c16d0e56ec864c8cb44a2663ae1d2e5a42f8
X-GitHub-Login: vgskye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9698a503e118..08051c60f46e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18328,6 +18328,15 @@
     githubId = 245573;
     name = "Dmitry Kalinkin";
   };
+  vgskye = {
+    name = "Skye Green";
+    email = "me@skye.vg";
+    github = "vgskye";
+    githubId = 116078858;
+    keys = [{
+      fingerprint = "CDEA 7E04 69E3 0885 A754  4B05 0104 BC05 F41B 77B8";
+    }];
+  };
   victormeriqui = {
     name = "Victor Meriqui";
     email = "victor.meriqui@ororatech.com";

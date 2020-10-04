From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add starcraft66
Date: Sun, 04 Oct 2020 21:04:19 +0000
Message-ID: <99593.patch.7f96ae12eb85@nixpkgs.nixlore.dev>
In-Reply-To: <99593@nixpkgs.nixlore.dev>
References: <99593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99593/commits/7f96ae12eb85cfb32d06d0ea33b40cae32f34bb5
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 009d938554c5..55b552ce1b25 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9734,4 +9734,14 @@
     github = "yanganto";
     githubId = 10803111;
   };
+  starcraft66 = {
+    name = "Tristan Gosselin-Hane";
+    email = "starcraft66@gmail.com";
+    github = "starcraft66";
+    githubId = 1858154;
+    keys = [{
+      "rsa4096/0x9D98CDACFF04FD78"
+      "8597 4506 EC69 5392 0443  0805 9D98 CDAC FF04 FD78"
+    }];
+  };
 }

From: "Matthew Penner" <me@matthewp.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add matthewpi
Date: Wed, 09 Mar 2022 18:12:22 +0000
Message-ID: <163481.patch.4f7da60916e9@nixpkgs.nixlore.dev>
In-Reply-To: <163481@nixpkgs.nixlore.dev>
References: <163481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163481/commits/4f7da60916e9c769b479f70ba103d9866e1c0e72
X-GitHub-Login: matthewpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6ec5f36f57ce..3c2231dac805 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7701,6 +7701,16 @@
     githubId = 279868;
     name = "Matti Kariluoma";
   };
+  matthewpi = {
+    email = "me+nix@matthewp.io";
+    github = "matthewpi";
+    githubId = 26559841;
+    name = "Matthew Penner";
+    keys = [{
+      longkeyid = "ed25519/0x31311906AD4CF6D6";
+      fingerprint = "5118 F1CC B7B0 6C17 4DD1  5267 3131 1906 AD4C F6D6";
+    }];
+  };
   maurer = {
     email = "matthew.r.maurer+nix@gmail.com";
     github = "maurer";

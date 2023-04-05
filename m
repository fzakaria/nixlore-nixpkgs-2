From: "Septem9er" <develop@septem9er.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add septem9er
Date: Wed, 05 Apr 2023 19:07:02 +0000
Message-ID: <224856.patch.61dfdf0ce0da@nixpkgs.nixlore.dev>
In-Reply-To: <224856@nixpkgs.nixlore.dev>
References: <224856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224856/commits/61dfdf0ce0da14f74ed3153ef2f4c66db2475e51
X-GitHub-Login: septem9er
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7c786c0abe33..de69623f7cf8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13708,6 +13708,16 @@
     githubId = 4805746;
     name = "Sebastian Jordan";
   };
+  septem9er = {
+  name = "Septem9er";
+  email = "develop@septem9er.de";
+  matrix = "@septem9er:fairydust.space";
+  github = "septem9er";
+  githubId = 33379902;
+  keys = [{
+    fingerprint = "C408 07F9 8677 3D98 EFF3 0980 355A 9AFB FD8E AD33";
+  }];
+};
   seqizz = {
     email = "seqizz@gmail.com";
     github = "seqizz";

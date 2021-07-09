From: =?utf-8?q?Niels_Kristian_Lysh=C3=B8j_Jensen?= <n@nk.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add nkje
Date: Fri, 09 Jul 2021 22:54:14 +0000
Message-ID: <129799.patch.97192751d7f1@nixpkgs.nixlore.dev>
In-Reply-To: <129799@nixpkgs.nixlore.dev>
References: <129799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129799/commits/97192751d7f159dea39a6b6706943c7440991c32
X-GitHub-Login: NKJe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ff7df97e4b8f..ab9c290b0785 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7542,6 +7542,16 @@
     githubId = 3159451;
     name = "Nicolas Schneider";
   };
+  nkje = {
+    name = "Niels Kristian Lyshøj Jensen";
+    email = "n@nk.je";
+    github = "NKJe";
+    githubId = 1102306;
+    keys = [{
+      longkeyid = "nistp256/0xDE3BADFECD31A89D";
+      fingerprint = "B956 C6A4 22AF 86A0 8F77  A8CA DE3B ADFE CD31 A89D";
+    }];
+  };
   nkpvk = {
     email = "niko.pavlinek@gmail.com";
     github = "nkpvk";

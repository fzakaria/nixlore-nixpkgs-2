From: "Sven Mattsen" <sven@sven.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add scm2342
Date: Wed, 19 Apr 2023 17:32:55 +0000
Message-ID: <227104.patch.03865edfeee0@nixpkgs.nixlore.dev>
In-Reply-To: <227104@nixpkgs.nixlore.dev>
References: <227104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227104/commits/03865edfeee0e1d3d542bd1330ed429716a13cf2
X-GitHub-Login: scm2342
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 27325e6132c5..ae644398d987 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15081,6 +15081,13 @@
       fingerprint = "30BB FF3F AB0B BB3E 0435  F83C 8E8F F66E 2AE8 D970";
     }];
   };
+  scm2342 = {
+    name = "Sven Mattsen";
+    email = "nix@sven.cc";
+    matrix = "@scm:matrix.sven.cc";
+    github = "scm2342";
+    githubId = 154108;
+  };
   scode = {
     email = "peter.schuller@infidyne.com";
     github = "scode";

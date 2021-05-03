From: "Alex Eyre" <A.Eyre@sms.ed.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add noreferences
Date: Mon, 03 May 2021 22:39:11 +0000
Message-ID: <121633.patch.2f88d5ae0864@nixpkgs.nixlore.dev>
In-Reply-To: <121633@nixpkgs.nixlore.dev>
References: <121633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121633/commits/2f88d5ae086441915d2fb923f2b17acc5305fee8
X-GitHub-Login: ahldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e9d5e811149f..5956ccdf7e58 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7249,6 +7249,12 @@
     githubId = 40049608;
     name = "Andy Chun";
   };
+  noreferences = {
+    email = "norkus@norkus.net";
+    github = "noreferences";
+    githubId = 13085275;
+    name = "Juozas Norkus";
+  };
   norfair = {
     email = "syd@cs-syd.eu";
     github = "NorfairKing";

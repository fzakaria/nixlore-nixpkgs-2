From: "Svend Sorensen" <svend@svends.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add myself to maintainers list
Date: Tue, 28 Jul 2020 18:17:29 +0000
Message-ID: <94097.patch.817cca7ef9ab@nixpkgs.nixlore.dev>
In-Reply-To: <94097@nixpkgs.nixlore.dev>
References: <94097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94097/commits/817cca7ef9ab2866b7c4948cc8335865a13b98e3
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 93c6422744f9..424c12f5900c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8577,6 +8577,12 @@
     githubId = 1040871;
     name = "Mathis Antony";
   };
+  svend = {
+    email = "svend@svends.net";
+    github = "svend";
+    githubId = 306190;
+    name = "Svend Sorensen";
+  };
   svrana = {
     email = "shaw@vranix.com";
     github = "svrana";

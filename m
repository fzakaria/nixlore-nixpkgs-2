From: "Jan van den Berg" <git@koozz.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Add self to maintainers.
Date: Wed, 29 Jul 2020 13:29:58 +0000
Message-ID: <94173.patch.1bcdaaa95337@nixpkgs.nixlore.dev>
In-Reply-To: <94173@nixpkgs.nixlore.dev>
References: <94173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94173/commits/1bcdaaa95337096a407f4b907ea58d1998c3878d
X-GitHub-Login: koozz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index acce135aa2e3..55aeb12d6e0c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9257,4 +9257,10 @@
     github = "deifactor";
     githubId = 30192992;
   };
+  koozz = {
+    name = "Jan van den Berg";
+    email = "264372+koozz@users.noreply.github.com";
+    github = "koozz";
+    githubId = 264372;
+  };
 }

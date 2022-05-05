From: "binsky" <timo@binsky.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add binsky
Date: Thu, 05 May 2022 13:04:25 +0000
Message-ID: <171658.patch.b99b2783ec24@nixpkgs.nixlore.dev>
In-Reply-To: <171658@nixpkgs.nixlore.dev>
References: <171658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171658/commits/b99b2783ec241b209a266091c0f3f07f9ffbb5fa
X-GitHub-Login: binsky08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 81631a4293f6..2ac1c3d8235d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1571,6 +1571,12 @@
     githubId = 185443;
     name = "Alexey Lebedeff";
   };
+  binsky = {
+    email = "timo@binsky.org";
+    github = "binsky08";
+    githubId = 30630233;
+    name = "Timo Triebensky";
+  };
   bjg = {
     email = "bjg@gnu.org";
     name = "Brian Gough";

From: "Julien Urraca" <julien@floxdev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add jurraca
Date: Mon, 24 Apr 2023 12:26:54 +0000
Message-ID: <227946.patch.bb28ce2edac5@nixpkgs.nixlore.dev>
In-Reply-To: <227946@nixpkgs.nixlore.dev>
References: <227946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227946/commits/bb28ce2edac595f6c12b4610b31831f4a67fd8ea
X-GitHub-Login: jurraca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add githubId to maintainers entry
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 201ba0545980..5db3c085f654 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7809,6 +7809,12 @@
     githubId = 2469618;
     name = "Junji Hashimoto";
   };
+  jurraca = {
+    email = "julienu@pm.me";
+    github = "jurraca";
+    githubId = 5124422;
+    name = "Julien Urraca";
+  };
   justinas = {
     email = "justinas@justinas.org";
     github = "justinas";

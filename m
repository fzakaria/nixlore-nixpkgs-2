From: "Ross A. Baker" <ross@rossabaker.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add @rossabaker as a maintainer
Date: Sat, 16 Sep 2023 03:48:14 +0000
Message-ID: <255416.patch.2f4999470be9@nixpkgs.nixlore.dev>
In-Reply-To: <255416@nixpkgs.nixlore.dev>
References: <255416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255416/commits/2f4999470be903518ca16a9bfc7eebce2e000ba2
X-GitHub-Login: rossabaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 12ea34f0fcb3..79daa5022fe7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14867,6 +14867,12 @@
       fingerprint = "1401 1B63 393D 16C1 AA9C  C521 8526 B757 4A53 6236";
     }];
   };
+  rossabaker = {
+    name = "Ross A. Baker";
+    email = "ross@rossabaker.com";
+    github = "rossabaker";
+    githubId = 142698;
+  };
   RossComputerGuy = {
     name = "Tristan Ross";
     email = "tristan.ross@midstall.com";

From: "Ahren Stevens-Taylor" <git@stevenstaylor.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix(maintainer): add maintainer
Date: Sun, 07 Aug 2022 12:15:09 +0000
Message-ID: <185542.patch.8bf1eab54db2@nixpkgs.nixlore.dev>
In-Reply-To: <185542@nixpkgs.nixlore.dev>
References: <185542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185542/commits/8bf1eab54db28098e4cde8990c548376cc146fba
X-GitHub-Login: AStevensTaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2847b88ac057..cffccb239432 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1167,6 +1167,12 @@
     githubId = 453170;
     name = "Alastair Pharo";
   };
+  astevenstaylor = {
+    email = "git@stevenstaylor.dev";
+    github = "astevenstaylor";
+    githubId = 1410338;
+    name = "Ahren Stevens-Taylor";
+  };
   astro = {
     email = "astro@spaceboyz.net";
     github = "astro";

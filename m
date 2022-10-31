From: "henkery" <jim@reupload.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add henkery
Date: Mon, 31 Oct 2022 15:09:18 +0000
Message-ID: <198791.patch.39b6dc8a293e@nixpkgs.nixlore.dev>
In-Reply-To: <198791@nixpkgs.nixlore.dev>
References: <198791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198791/commits/39b6dc8a293e3980e6a10000d9f99e1512cb4e72
X-GitHub-Login: henkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f4ee00d45446..efd74aeed63f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5378,6 +5378,12 @@
     matrix = "@chris:netsoj.nl";
     name = "Chris Josten";
   };
+  henkery = {
+    email = "jim@reupload.nl";
+    github = "henkery";
+    githubId = 1923309;
+    name = "Jim van Abkoude";
+  };
   henrikolsson = {
     email = "henrik@fixme.se";
     github = "henrikolsson";

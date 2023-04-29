From: "Thomas Bach" <info@thomasbach.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add thomasbach-dev
Date: Sat, 29 Apr 2023 05:49:27 +0000
Message-ID: <228853.patch.e8f7c18a8af7@nixpkgs.nixlore.dev>
In-Reply-To: <228853@nixpkgs.nixlore.dev>
References: <228853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228853/commits/e8f7c18a8af71d36c044331f7cc3e70acca54750
X-GitHub-Login: thomasbach-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c0225a54b3e6..ac6aaef9dc80 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15516,6 +15516,12 @@
     githubId = 7709;
     name = "Thomaz Leite";
   };
+  thomasbach-dev = {
+    name = "Thomas Bach";
+    github = "thomasbach-dev";
+    githubId = 63091663;
+    email = "github@thomasbach.dev";
+  };
   thomasdesr = {
     email = "git@hive.pw";
     github = "thomasdesr";

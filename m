From: "Wesley Nelson" <wgn@wesnel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add wesnel
Date: Fri, 19 Aug 2022 09:04:05 +0000
Message-ID: <187414.patch.0d9cbe73eae4@nixpkgs.nixlore.dev>
In-Reply-To: <187414@nixpkgs.nixlore.dev>
References: <187414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187414/commits/0d9cbe73eae416ecf273ecbf1c0b0c197117ec06
X-GitHub-Login: wesnel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index be0cfb4930ca..a116b4849959 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13942,6 +13942,15 @@
     github = "wentasah";
     githubId = 140542;
   };
+  wesnel = {
+    name = "Wesley Nelson";
+    email = "wgn@wesnel.dev";
+    github = "wesnel";
+    githubId = 43357387;
+    keys = [{
+      fingerprint = "F844 80B2 0CA9 D6CC C7F5  2479 A776 D2AD 099E 8BC0";
+    }];
+  };
   wheelsandmetal = {
     email = "jakob@schmutz.co.uk";
     github = "wheelsandmetal";

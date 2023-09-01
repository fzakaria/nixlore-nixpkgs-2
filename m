From: "ayham" <me@ayham.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add ayham
Date: Fri, 01 Sep 2023 15:13:53 +0000
Message-ID: <252796.patch.8d4bed20ee34@nixpkgs.nixlore.dev>
In-Reply-To: <252796@nixpkgs.nixlore.dev>
References: <252796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252796/commits/8d4bed20ee34034d0f150a4fd58a19ce515c94d6
X-GitHub-Login: ayham-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 79cca0e7b0907..a82f5e4b7d1d8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1747,6 +1747,15 @@
     githubId = 135230;
     name = "Aycan iRiCAN";
   };
+  ayham = {
+    email = "me@ayham.xyz";
+    name = "ayham";
+    github = "ayham";
+    githubId = 56314286;
+    keys = [{
+      fingerprint = "8C38 DD3A 3030 F8AE B8A9  A2BC 783F 6DE2 77DA 7BFF";
+    }];
+  };
   aynish = {
     github = "Chickensoupwithrice";
     githubId = 22575913;

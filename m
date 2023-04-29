From: "netfox" <say-hi@netfox.rip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add netfox
Date: Sat, 29 Apr 2023 10:46:43 +0000
Message-ID: <228891.patch.eae0208250dc@nixpkgs.nixlore.dev>
In-Reply-To: <228891@nixpkgs.nixlore.dev>
References: <228891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228891/commits/eae0208250dc7e38331421a3101f836bcd88e58e
X-GitHub-Login: 0xnetfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9ea2f578de3a..1d65a6367fc0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10945,6 +10945,16 @@
     githubId = 34162313;
     name = "Jason Wing";
   };
+  netfox = {
+    name = "netfox";
+    email = "say-hi@netfox.rip";
+    matrix = "@netfox:catgirl.cloud";
+    github = "0xnetfox";
+    githubId = 97521402;
+    keys = [{
+      fingerprint = "E8E9 43D7 EB83 DB77 E41C  D87F 9C77 CB70 F2E6 3EF7";
+    }];
+  };
   netixx = {
     email = "dev.espinetfrancois@gmail.com";
     github = "netixx";

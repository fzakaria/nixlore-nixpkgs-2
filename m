From: "The Starfire" <stfr@pissmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add stfr
Date: Sat, 14 Oct 2023 07:04:46 +0000
Message-ID: <261004.patch.43e6e84156d8@nixpkgs.nixlore.dev>
In-Reply-To: <261004@nixpkgs.nixlore.dev>
References: <261004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261004/commits/43e6e84156d859fe06639550c58a16ce9b751e94
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9698a503e118..92cb765f6ffa 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16695,6 +16695,16 @@
     githubId = 853468;
     name = "Steven Roose";
   };
+  stfr = {
+    name = "The Starfire";
+    email = "stfr@pissmail.com";
+    matrix = "@starsfire:mozilla.org";
+    github = "stf1re";
+    githubId = 147901952;
+    keys = [{
+      fingerprint = "C772 5ECE 3EB6 7A6B 4E81  E305 EE30 6F66 485B 6D4D";
+    }];
+  };
   stianlagstad = {
     email = "stianlagstad@gmail.com";
     github = "stianlagstad";

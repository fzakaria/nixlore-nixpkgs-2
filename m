From: "Anillc" <i@anillc.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add Anillc
Date: Mon, 11 Apr 2022 12:53:09 +0000
Message-ID: <168273.patch.fc5762515241@nixpkgs.nixlore.dev>
In-Reply-To: <168273@nixpkgs.nixlore.dev>
References: <168273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168273/commits/fc576251524198b6c3e0a91f9e34b048d13f6e01
X-GitHub-Login: Anillc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0ee545962645..eeb3fb34dc79 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -787,6 +787,16 @@
     githubId = 1771266;
     name = "Vo Anh Duy";
   };
+  Anillc = {
+    name = "Anillc";
+    email = "i@anillc.cn";
+    github = "Anillc";
+    githubId = 23411248;
+    keys = [{
+      longkeyid = "ed25519/0x0BE8A88F47B2145C";
+      fingerprint = "6141 1E4F FE10 CE7B 2E14  CD76 0BE8 A88F 47B2 145C";
+    }];
+  };
   anirrudh = {
     email = "anik597@gmail.com";
     github = "anirrudh";

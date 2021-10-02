From: "Matilde Ametrine" <matilde@diffyq.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add @matilde-ametrine
Date: Sat, 02 Oct 2021 04:03:11 +0000
Message-ID: <140233.patch.f017f6926e9e@nixpkgs.nixlore.dev>
In-Reply-To: <140233@nixpkgs.nixlore.dev>
References: <140233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140233/commits/f017f6926e9e4f80b10288e4059476ed01875db5
X-GitHub-Login: matilde-ametrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 892f671d3b0d..cfb179413ea5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -578,6 +578,16 @@
     githubId = 2626481;
     name = "Ambroz Bizjak";
   };
+  ametrine = {
+    name = "Matilde Ametrine";
+    email = "matilde@diffyq.xyz";
+    github = "matilde-ametrine";
+    githubId = 90799677;
+    keys = [{
+      longkeyid = "rsa3072/0x07EE1FFCA58A11C5";
+      fingerprint = "7931 EB4E 4712 D7BE 04F8  6D34 07EE 1FFC A58A 11C5";
+    }];
+  };
   amiddelk = {
     email = "amiddelk@gmail.com";
     github = "amiddelk";

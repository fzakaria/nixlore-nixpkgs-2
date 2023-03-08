From: =?utf-8?q?Micha=C5=82_Mieszczak?= <michal@mieszczak.com.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add longer
Date: Wed, 08 Mar 2023 19:19:49 +0000
Message-ID: <220196.patch.4c62f1c7837c@nixpkgs.nixlore.dev>
In-Reply-To: <220196@nixpkgs.nixlore.dev>
References: <220196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220196/commits/4c62f1c7837c7825ce8844b66d000dffd40757d5
X-GitHub-Login: LongerHV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 659d7ad3b8f5..83e86ef7cf8a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8660,6 +8660,12 @@
       fingerprint = "74F5 E5CC 19D3 B5CB 608F  6124 68FF 81E6 A785 0F49";
     }];
   };
+  longer = {
+    email = "michal@mieszczak.com.pl";
+    name = "Michał Mieszczak";
+    github = "LongerHV";
+    githubId = 46924944;
+  };
   lourkeur = {
     name = "Louis Bettens";
     email = "louis@bettens.info";

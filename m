From: "Anders Asheim Hennum" <754494+andehen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add andehen to maintainers list
Date: Fri, 05 Jun 2020 14:52:08 +0000
Message-ID: <89546.patch.146e71185f0b@nixpkgs.nixlore.dev>
In-Reply-To: <89546@nixpkgs.nixlore.dev>
References: <89546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89546/commits/146e71185f0b567ac9894f694b8c968265d9c87f
X-GitHub-Login: andehen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d3bcd2598fff..54a018aad5f8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -466,6 +466,12 @@
     githubId = 858965;
     name = "Andrew Morsillo";
   };
+  andehen = {
+    email = "git@andehen.net";
+    github = "andehen";
+    githubId = 754494;
+    name = "Anders Asheim Hennum";
+  };
   andersk = {
     email = "andersk@mit.edu";
     github = "andersk";

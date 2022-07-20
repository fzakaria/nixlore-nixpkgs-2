From: "Emil \"AngryAnt\" Johansen" <git@eej.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainer: angryant
Date: Wed, 20 Jul 2022 11:15:58 +0000
Message-ID: <182196.patch.27b1aca59dc3@nixpkgs.nixlore.dev>
In-Reply-To: <182196@nixpkgs.nixlore.dev>
References: <182196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182196/commits/27b1aca59dc3e84e6f5ea52c961f34d1dd194b19
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 68496e0d54c2..915c10bcd4a8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -845,6 +845,16 @@
     githubId = 11699655;
     name = "Stanislas Lange";
   };
+  AngryAnt = {
+    name = "Emil Johansen";
+  	email = "git@eej.dk";
+  	matrix = "@angryant:envs.net";
+  	github = "AngryAnt";
+  	githubId = "102513";
+  	keys = [{
+      fingerprint = "B7B7 582E 564E 789B FCB8  71AB 0C6D FE2F B234 534A";
+    }];
+  };
   anhdle14 = {
     name = "Le Anh Duc";
     email = "anhdle14@icloud.com";

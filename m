From: "David Reaver" <johndreaver@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Add myself as a maintainer
Date: Sun, 12 Sep 2021 18:22:19 +0000
Message-ID: <137555.patch.5988c7d29ce4@nixpkgs.nixlore.dev>
In-Reply-To: <137555@nixpkgs.nixlore.dev>
References: <137555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137555/commits/5988c7d29ce4f35a5dc9988d7797fff3dab054e1
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have another open PR doing this, and I forgot that wasn't merged.
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 628a42ce1f00..d6fd770bebc0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4977,6 +4977,12 @@
     githubId = 117874;
     name = "Jeroen de Haas";
   };
+  jdreaver = {
+    email = "johndreaver@gmail.com";
+    github = "jdreaver";
+    githubId = 1253071;
+    name = "David Reaver";
+  };
   jduan = {
     name = "Jingjing Duan";
     email = "duanjingjing@gmail.com";

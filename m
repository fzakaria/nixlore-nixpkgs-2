From: "Jakob Hagl" <jakob.hagl@hellothere.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] maintainer: add githubId and githubName
Date: Wed, 13 Oct 2021 10:01:43 +0000
Message-ID: <141480.patch.9733d9172c3a@nixpkgs.nixlore.dev>
In-Reply-To: <141480@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480/commits/9733d9172c3a02ef95ef8675ac9fefae45ee9a72
X-GitHub-Login: Jakobu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bbd6ae06b5d7..252503405888 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5057,6 +5057,8 @@
   };
   jakobu5 = {
     email = "m1a2.jakob@gmail.com";
+    github = "Jakobu5";
+    githubId = 32122722;
     name = "Jakob Hagl";
   };
   jakubgs = {

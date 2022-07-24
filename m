From: "Producer Matt" <58014742+ProducerMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add ProducerMatt
Date: Sun, 24 Jul 2022 18:24:23 +0000
Message-ID: <182729.patch.cc787369bf87@nixpkgs.nixlore.dev>
In-Reply-To: <182729@nixpkgs.nixlore.dev>
References: <182729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182729/commits/cc787369bf875d7ec57dd4f29a2e026e6857fe8e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 83322150b0f91f9a555d4b91a912a4854355b16f)
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9986f669c09f..4aee4500cfa1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10302,6 +10302,12 @@
       }
     ];
   };
+  ProducerMatt = {
+    name = "Matthew Pherigo";
+    email = "ProducerMatt42@gmail.com";
+    github = "ProducerMatt";
+    githubId = 58014742;
+  };
   Profpatsch = {
     email = "mail@profpatsch.de";
     github = "Profpatsch";

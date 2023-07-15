From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/46] quick fix
Date: Sat, 15 Jul 2023 22:19:14 +0000
Message-ID: <243735.patch.bf6cf6142240@nixpkgs.nixlore.dev>
In-Reply-To: <243735@nixpkgs.nixlore.dev>
References: <243735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243735/commits/bf6cf6142240b0c92ae6aacbb3e5d41329091213
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/readline/update-patch-set.sh | 1 -
 1 file changed, 1 deletion(-)
 delete mode 120000 pkgs/development/libraries/readline/update-patch-set.sh

diff --git a/pkgs/development/libraries/readline/update-patch-set.sh b/pkgs/development/libraries/readline/update-patch-set.sh
deleted file mode 120000
index d4f5cd2f3126..000000000000
--- a/pkgs/development/libraries/readline/update-patch-set.sh
+++ /dev/null
@@ -1 +0,0 @@
-../../../shells/bash/update-patch-set.sh
\ No newline at end of file

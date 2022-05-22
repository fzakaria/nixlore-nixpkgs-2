From: "legendofmiracles" <30902201+legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-blame-ignore-revs: fix typo
Date: Sun, 22 May 2022 01:40:23 +0000
Message-ID: <173946.patch.a936b2871309@nixpkgs.nixlore.dev>
In-Reply-To: <173946@nixpkgs.nixlore.dev>
References: <173946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173946/commits/a936b287130954bcaf224a4c915f92e8e21a8e88
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 4a581f9dcea3..c4496ccce0e4 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -13,7 +13,7 @@
 # To not have to set the option in every repository it is needed in,
 # save the following script in your path with the name "git-bblame"
 # now you can run
-# $ git bblame $FILE
+# $ git blame $FILE
 # to use the .git-blame-ignore-revs file if it is present.
 #
 # #!/usr/bin/env bash

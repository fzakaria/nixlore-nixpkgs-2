From: "tom" <tom@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcrypt: remove patch author
Date: Wed, 17 Feb 2021 03:22:55 +0000
Message-ID: <113359.patch.4b790b41f589@nixpkgs.nixlore.dev>
In-Reply-To: <113359@nixpkgs.nixlore.dev>
References: <113359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113359/commits/4b790b41f5899503c449cf1b623fb2ce0740c9ec
X-GitHub-Login: disposable8347
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes my info so that it is not searchable on GitHub.
---
 pkgs/tools/misc/mcrypt/malloc_to_stdlib.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/mcrypt/malloc_to_stdlib.patch b/pkgs/tools/misc/mcrypt/malloc_to_stdlib.patch
index e92f5a46ae7e..6bead60dc56b 100755
--- a/pkgs/tools/misc/mcrypt/malloc_to_stdlib.patch
+++ b/pkgs/tools/misc/mcrypt/malloc_to_stdlib.patch
@@ -1,5 +1,5 @@
 From e295844e8ef5c13487996ab700e5f12a7fadb1a6 Mon Sep 17 00:00:00 2001
-From: Nima Vasseghi <nmv@fb.com>
+From: Private <private@private.priv>
 Date: Wed, 30 Dec 2020 16:06:46 -0800
 Subject: [PATCH] malloc.h to stdlib.h in rfc2440.c
 

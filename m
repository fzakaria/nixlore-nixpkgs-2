From: "WORLDofPEACE" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update nixos/doc/manual/installation/installing.xml
Date: Thu, 03 Sep 2020 03:18:47 +0000
Message-ID: <96991.patch.0e7f6a884b93@nixpkgs.nixlore.dev>
In-Reply-To: <96991@nixpkgs.nixlore.dev>
References: <96991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96991/commits/0e7f6a884b939823471cde875cf258a2aa2b3535
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jon <jonringer@users.noreply.github.com>
---
 nixos/doc/manual/installation/installing.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index e14b6fd07c7e..6df1d8303483 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -73,7 +73,7 @@
     can use activated SSH daemon. You need to copy your ssh key to either
     <literal>/home/nixos/.ssh/authorized_keys</literal> or
     <literal>/root/.ssh/authorized_keys</literal> (Tip: For installers with a
-    modifiable filesystem such as the sd-card installer image a key can be be manually
+    modifiable filesystem such as the sd-card installer image a key can be manually
     placed by mounting the image on a different machine). Alternatively you must set
     a password for either <literal>root</literal> or <literal>nixos</literal> with
     <command>passwd</command> to be able to login.

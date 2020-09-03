From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update nixos/doc/manual/installation/installing.xml
Date: Thu, 03 Sep 2020 03:18:46 +0000
Message-ID: <96991.patch.60d30e13f7fe@nixpkgs.nixlore.dev>
In-Reply-To: <96991@nixpkgs.nixlore.dev>
References: <96991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96991/commits/60d30e13f7fef6faec53a411340f0f151b32a2e1
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Samuel Dionne-Riel <samuel@dionne-riel.com>
---
 nixos/doc/manual/installation/installing.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index a9f60df92488..e14b6fd07c7e 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -73,7 +73,7 @@
     can use activated SSH daemon. You need to copy your ssh key to either
     <literal>/home/nixos/.ssh/authorized_keys</literal> or
     <literal>/root/.ssh/authorized_keys</literal> (Tip: For installers with a
-    modifyable filesystem such as the sd-card installer image a key can be be manual
+    modifiable filesystem such as the sd-card installer image a key can be be manually
     placed by mounting the image on a different machine). Alternatively you must set
     a password for either <literal>root</literal> or <literal>nixos</literal> with
     <command>passwd</command> to be able to login.

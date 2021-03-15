From: "Jade" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manual/installation: s/boot.loader.systemd/boot.loader.systemd-boot
Date: Mon, 15 Mar 2021 08:27:19 +0000
Message-ID: <116387.patch.c6189e2f284f@nixpkgs.nixlore.dev>
In-Reply-To: <116387@nixpkgs.nixlore.dev>
References: <116387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116387/commits/c6189e2f284fc0be00a93f3fbdbe4e0d50f00402
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The link had the wrong title.
---
 nixos/doc/manual/installation/installing.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index bedeb7ccfa8e..02f6bd6bed4e 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -374,7 +374,7 @@
         You may want to look at the options starting with
         <option><link linkend="opt-boot.loader.efi.canTouchEfiVariables">boot.loader.efi</link></option>
         and
-        <option><link linkend="opt-boot.loader.systemd-boot.enable">boot.loader.systemd</link></option>
+        <option><link linkend="opt-boot.loader.systemd-boot.enable">boot.loader.systemd-boot</link></option>
         as well.
        </para>
       </listitem>

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcad: 3.27.1.3 -> 3.27.1.6
Date: Wed, 02 Feb 2022 10:03:42 +0000
Message-ID: <157110.c1027770756@nixpkgs.nixlore.dev>
In-Reply-To: <157110@nixpkgs.nixlore.dev>
References: <157110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157110#issuecomment-1027770756
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the bot's hash corresponds to
```diff
--- a/pkgs/applications/misc/qcad/default.nix
+++ b/pkgs/applications/misc/qcad/default.nix
@@ -26 +26 @@ mkDerivation rec {
-    rev = "v${version}";
+    rev = "3af32a2";
```

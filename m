From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnunet: 0.14.0 -> 0.14.1; gnunet-gtk 0.13.1 -> 0.14.0
Date: Wed, 14 Apr 2021 19:14:38 +0000
Message-ID: <110606.c819767323@nixpkgs.nixlore.dev>
In-Reply-To: <110606@nixpkgs.nixlore.dev>
References: <110606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110606#issuecomment-819767323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
_pixbuf-2.0 -lgio-2.0 -lgobject-2.0 -lglib-2.0
       > checking for gnutls... --with-gnutls not specified
       > checking gnutls/abstract.h usability... yes
       > checking gnutls/abstract.h presence... yes
       > checking for gnutls/abstract.h... yes
       > checking for gnutls_pubkey_import in -lgnutls... yes
       > checking for GNUnet core... /nix/store/7nccbpwifxivnjvd26p5p1i1rky92zdf-gnunet-0.14.0
       > checking for GNUnet util library in /nix/store/gal466zyk6zxlrv7c3jwmj5p504dj72v-gnunet-gtk-0.13.1... checking for gnunet/gnunet_util_lib.h... no
       > checking for gnunet/gnunet_conversation_service.h... no
       > configure: error: gnunet-gtk requires GNUnet
       For full logs, run 'nix log /nix/store/0xm6h4jb6jv3hwchchrab9hbc0ac1wgc-gnunet-gtk-0.13.1.drv'.
```

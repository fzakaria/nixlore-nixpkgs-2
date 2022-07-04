From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mullvad{,-vpn}: 2022.1 -> 2022.2
Date: Mon, 04 Jul 2022 23:48:51 +0000
Message-ID: <180180.rc913297653@nixpkgs.nixlore.dev>
In-Reply-To: <180180.patch.295656a45ae1@nixpkgs.nixlore.dev>
References: <180180@nixpkgs.nixlore.dev> <180180.patch.295656a45ae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180180#discussion_r913297653
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad/mullvad.nix b/pkgs/applications/networking/mullvad/mullvad.nix
> @@ -13,29 +13,18 @@
>  , openvpn-mullvad
>  , shadowsocks-rust
>  }:
> -let

This is quite ideal, very glad they made this change upstream.

I'll be able to test this some time tomorrow.

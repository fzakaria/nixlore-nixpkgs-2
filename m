From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots: set default to 0.16
Date: Sun, 27 Aug 2023 20:59:49 +0000
Message-ID: <245704.rc1306721970@nixpkgs.nixlore.dev>
In-Reply-To: <245704.rc1304594973@nixpkgs.nixlore.dev>
References: <245704@nixpkgs.nixlore.dev> <245704.rc1304594973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245704#discussion_r1306721970
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywlroots/default.nix b/pkgs/development/python-modules/pywlroots/default.nix
> @@ -9,7 +9,7 @@
>  , pixman
>  , pythonOlder
>  , udev
> -, wlroots
> +, wlroots_0_15

Personally I prefer it explicit. ( ͡° ͜ʖ ͡°)

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Postfix 3.6.2
Date: Tue, 27 Jul 2021 07:41:29 +0000
Message-ID: <131649.rc677199286@nixpkgs.nixlore.dev>
In-Reply-To: <131649.patch.69a63587e048@nixpkgs.nixlore.dev>
References: <131649@nixpkgs.nixlore.dev> <131649.patch.69a63587e048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131649#discussion_r677199286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/postfix/default.nix b/pkgs/servers/mail/postfix/default.nix
> @@ -103,6 +103,6 @@ in stdenv.mkDerivation rec {
>      description = "A fast, easy to administer, and secure mail server";
>      license = with licenses; [ ipl10 epl20 ];
>      platforms = platforms.linux;
> -    maintainers = with maintainers; [ globin dotlambda ];
> +    maintainers = with maintainers; [ globin dotlambda nlewo ];

You do not exist as a maintainer yet.

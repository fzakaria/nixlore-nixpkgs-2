From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asterisk: Bump all packages
Date: Wed, 07 Oct 2020 17:33:39 +0000
Message-ID: <99961.rc501190178@nixpkgs.nixlore.dev>
In-Reply-To: <99961.rc501172576@nixpkgs.nixlore.dev>
References: <99961@nixpkgs.nixlore.dev> <99961.rc501172576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99961#discussion_r501190178
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/asterisk/default.nix b/pkgs/servers/asterisk/default.nix
> @@ -78,14 +79,9 @@ let
>      };
>    };
>  
> -  pjproject_2_7_1 = fetchurl {

I wanted it to be exactly the file it expects. There was a hash somewhere iirc

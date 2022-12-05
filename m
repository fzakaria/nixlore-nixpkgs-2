From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jtag-remote-server: unstable-2022-06-09 -> unstable-2022-10-28
Date: Mon, 05 Dec 2022 09:12:24 +0000
Message-ID: <204609.rc1039331651@nixpkgs.nixlore.dev>
In-Reply-To: <204609.patch.05e9ba89df9d@nixpkgs.nixlore.dev>
References: <204609@nixpkgs.nixlore.dev> <204609.patch.05e9ba89df9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204609#discussion_r1039331651
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/jtag-remote-server/default.nix b/pkgs/development/embedded/jtag-remote-server/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "unstable-2022-10-28";
>  
>    src = fetchFromGitHub {
>      owner = "jiegec";
>      repo = pname;
> -    rev = "917d8d298423ba1aa6e75aa92e009b7f27f74a57";
> -    hash = "sha256-Jy0OyRgn9SYpjP3HYWPvRirfxXk4/vMYvZuI3XpPtBw=";
> +    rev = "e12e5b20838d329aea68de7a8028051e0579c003";

Let's see if we can get [tags](https://github.com/jiegec/jtag-remote-server/issues/1).

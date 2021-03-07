From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Sun, 07 Mar 2021 02:39:59 +0000
Message-ID: <114449.rc588961827@nixpkgs.nixlore.dev>
In-Reply-To: <114449.patch.1845b0533da0@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.patch.1845b0533da0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r588961827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/gerbil-utils.nix b/pkgs/development/compilers/gerbil/gerbil-utils.nix
> @@ -1,19 +1,17 @@
> [...]
>      owner = "fare";
>      repo = "gerbil-utils";
> -    rev = "8b481b787e13e07e14d0718d670aab016131a090";
> -    sha256 = "0br8k5b2wcv4wcp65r2bfhji3af2qgqjspf41syqslq9awx47f3m";
> +    rev = "91db20232b3f7cd094f84af9db032a0e672a100f";
> +    sha256 = "1vmaz4xlqkf6k9m5vyvxvaw65vq6aq168c86p4wdvpr4g7c2hk2p";
>    };
>    meta = {

```suggestion
  };

  meta = with lib; {
```

From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_14: 1.14.4 -> 1.14.5
Date: Mon, 22 May 2023 21:56:18 +0000
Message-ID: <233440.rc1201207280@nixpkgs.nixlore.dev>
In-Reply-To: <233440.patch.9c9d0a0a4c2c@nixpkgs.nixlore.dev>
References: <233440@nixpkgs.nixlore.dev> <233440.patch.9c9d0a0a4c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233440#discussion_r1201207280
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/elixir/1.14.nix b/pkgs/development/interpreters/elixir/1.14.nix
> @@ -1,8 +1,8 @@
>  { mkDerivation }:
>  
>  mkDerivation {
> -  version = "1.14.4";
> -  sha256 = "sha256-mV40pSpLrYKT43b8KXiQsaIB+ap+B4cS2QUxUoylm7c=";
> +  version = "1.14.5";
> +  sha256 = "sha256-bCCTjFT+FG1hz+0H6k/izbCmi0JgO3Kkqc3LWWCs5Po=";
>    # https://hexdocs.pm/elixir/1.14.4/compatibility-and-deprecations.html#compatibility-between-elixir-and-erlang-otp

```suggestion
  # https://hexdocs.pm/elixir/1.14.5/compatibility-and-deprecations.html#compatibility-between-elixir-and-erlang-otp
```

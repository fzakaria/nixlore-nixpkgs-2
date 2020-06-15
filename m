From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blockbook: 0.3.3 -> 0.3.4
Date: Mon, 15 Jun 2020 10:24:19 +0000
Message-ID: <90310.rc440078190@nixpkgs.nixlore.dev>
In-Reply-To: <90310.patch.886dacab6dcb@nixpkgs.nixlore.dev>
References: <90310@nixpkgs.nixlore.dev> <90310.patch.886dacab6dcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90310#discussion_r440078190
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/blockbook/default.nix b/pkgs/servers/blockbook/default.nix
> @@ -14,14 +14,14 @@
>  
>  buildGoModule rec {
>    pname = "blockbook";
> -  version = "0.3.3";
> +  version = "0.3.4";
>    commit = "b6961ca";

```suggestion
  commit = "eb4e10a";
```

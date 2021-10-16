From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/cloudflared: init
Date: Sat, 16 Oct 2021 11:43:07 +0000
Message-ID: <141330.rc730252185@nixpkgs.nixlore.dev>
In-Reply-To: <141330.rc726777134@nixpkgs.nixlore.dev>
References: <141330@nixpkgs.nixlore.dev> <141330.rc726777134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141330#discussion_r730252185
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1,53 +1,53 @@
>  /* List of NixOS maintainers.
> -    ```nix
> -    handle = {
> -      # Required
> -      name = "Your name";
> -      email = "address@example.org";
> +  ```nix

Revert please.

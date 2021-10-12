From: "piperswe" <piperswe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/cloudflared: init
Date: Tue, 12 Oct 2021 05:42:15 +0000
Message-ID: <141330.rc726777134@nixpkgs.nixlore.dev>
In-Reply-To: <141330.patch.3ac5adfde405@nixpkgs.nixlore.dev>
References: <141330@nixpkgs.nixlore.dev> <141330.patch.3ac5adfde405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141330#discussion_r726777134
X-GitHub-Login: piperswe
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

accidentally reformatted on save via nixpkgs-fmt, is that ok or should I revert this change?

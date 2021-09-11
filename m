From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/doc: Convert more articles to CommonMark
Date: Sat, 11 Sep 2021 18:25:17 +0000
Message-ID: <137082.rc706646546@nixpkgs.nixlore.dev>
In-Reply-To: <137082.patch.5aaeddee5f2d@nixpkgs.nixlore.dev>
References: <137082@nixpkgs.nixlore.dev> <137082.patch.5aaeddee5f2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137082#discussion_r706646546
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/administration/containers.chapter.md b/nixos/doc/manual/administration/containers.chapter.md
> @@ -0,0 +1,28 @@
> [...]
> +
> +NixOS allows you to easily run other NixOS instances as *containers*.
> +Containers are a light-weight approach to virtualisation that runs
> +software in the container at the same speed as in the host system. NixOS
> +containers share the Nix store of the host, making container creation
> +very efficient.
> +
> +::: {.warning}

Is this valid markdown syntax?

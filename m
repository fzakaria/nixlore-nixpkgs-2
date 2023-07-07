From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc syntax section into chapter, link from nixos manual
Date: Fri, 07 Jul 2023 08:37:58 +0000
Message-ID: <241871.rc1255469443@nixpkgs.nixlore.dev>
In-Reply-To: <241871.rc1254317834@nixpkgs.nixlore.dev>
References: <241871@nixpkgs.nixlore.dev> <241871.rc1254317834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241871#discussion_r1255469443
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/contributing-to-this-manual.chapter.md b/nixos/doc/manual/contributing-to-this-manual.chapter.md
> @@ -2,6 +2,8 @@
>  
>  The [DocBook] and CommonMark sources of the NixOS manual are in the [nixos/doc/manual](https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual) subdirectory of the [Nixpkgs](https://github.com/NixOS/nixpkgs) repository.
>  
> +See the [nixpkgs documentation syntax](https://nixos.org/manual/nixpkgs/unstable/#sec-contributing-markup).

We intentionally do not make any corrections other than the modifications that are necessary for linking. Corrections that have to do with docbook will be in another PR.

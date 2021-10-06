From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.system.boot.kernel: stronger constraints for kernelParam type
Date: Wed, 06 Oct 2021 21:54:42 +0000
Message-ID: <133625.rc723703617@nixpkgs.nixlore.dev>
In-Reply-To: <133625.rc723167121@nixpkgs.nixlore.dev>
References: <133625@nixpkgs.nixlore.dev> <133625.rc723167121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133625#discussion_r723703617
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -171,7 +171,6 @@ pt-services.clipcat.enable).
> 
>  - `programs.neovim.runtime` switched to a `linkFarm` internally, making it impossible to use wildcards in the `source` argument.
> 
> -<<<<<<< HEAD

wasn't me, look at the base commit)

i'm going to rebase that anyway if someone drops by and tells that "yeah, just fix the conflicts and good to go"

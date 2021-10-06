From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.system.boot.kernel: stronger constraints for kernelParam type
Date: Wed, 06 Oct 2021 11:56:45 +0000
Message-ID: <133625.rc723167121@nixpkgs.nixlore.dev>
In-Reply-To: <133625@nixpkgs.nixlore.dev>
References: <133625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133625#discussion_r723167121
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -171,7 +171,6 @@ pt-services.clipcat.enable).
> 
>  - `programs.neovim.runtime` switched to a `linkFarm` internally, making it impossible to use wildcards in the `source` argument.
> 
> -<<<<<<< HEAD

You forgot this

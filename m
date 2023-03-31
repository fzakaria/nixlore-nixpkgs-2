From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: 9.31.0 -> 10.12.0
Date: Fri, 31 Mar 2023 14:06:01 +0000
Message-ID: <222113.c1491979676@nixpkgs.nixlore.dev>
In-Reply-To: <222113@nixpkgs.nixlore.dev>
References: <222113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222113#issuecomment-1491979676
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for taking a couple days to get back to this, but looks like you've got it under control. Nice job!

> @chasecaleb Please give
> 
> ```shell
> NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:johnrichardrinehart/nixpkgs/johnrichardrinehart/fix-postman-linker#postman
> ```
> 
> a try.

@johnrichardrinehart verified - that works for me :100:

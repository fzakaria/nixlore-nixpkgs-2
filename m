From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: 9.31.0 -> 10.12.0
Date: Fri, 31 Mar 2023 14:13:03 +0000
Message-ID: <222113.c1491990000@nixpkgs.nixlore.dev>
In-Reply-To: <222113@nixpkgs.nixlore.dev>
References: <222113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222113#issuecomment-1491990000
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for taking a couple days to get back to this, but looks like you've got it under control. Nice job!
> 
> > @chasecaleb Please give
> > 
> > ```shell
> > NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:johnrichardrinehart/nixpkgs/johnrichardrinehart/fix-postman-linker#postman
> > ```
> > 
> > a try.
> 
> @johnrichardrinehart verified - that works for me :100:

Haha, all good. I only put up this work less than a day ago. Thanks for confirming it fixes!

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fltk*: Bump
Date: Sun, 26 Dec 2021 19:56:36 +0000
Message-ID: <151782.c1001233276@nixpkgs.nixlore.dev>
In-Reply-To: <151782@nixpkgs.nixlore.dev>
References: <151782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151782#issuecomment-1001233276
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 151782` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 9 packages marked as broken and skipped:
> 6 packages failed to build:
> 
>     * octavePackages.gsl
> 
>     * octavePackages.level-set
> 
>     * octavePackages.ocl
> 
>     * octavePackages.strings
> 
>     * octavePackages.tisean
> 
>     * octavePackages.video

Perhaps we should set these as broken on darwin? Whether it's due to this PR or not..

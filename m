From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: mark broken on darwin
Date: Thu, 26 Nov 2020 01:44:34 +0000
Message-ID: <104752.c734025431@nixpkgs.nixlore.dev>
In-Reply-To: <104752@nixpkgs.nixlore.dev>
References: <104752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104752#issuecomment-734025431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Result of `nixpkgs-review pr 104752` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 
> This won't usually do anything if you just mark a package as broken, I think. You might have to try explicitly specifying the package (e.g. `-p flashrom`).

I need to remember this for mass rebuilds.

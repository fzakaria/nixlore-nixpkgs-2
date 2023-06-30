From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Fri, 30 Jun 2023 22:47:54 +0000
Message-ID: <177578.c1615255623@nixpkgs.nixlore.dev>
In-Reply-To: <177578@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#issuecomment-1615255623
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 177578` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 3 packages failed to build:
> 
>     * lorien
> 
>     * oh-my-git
> 
>     * pixelorama
> 
> 
> 26 packages built:

Ah thanks.  I see the problem here.  One of the recent changes I merged in was incomplete, and then I failed to merge it properly.  I'll get that fixed today.

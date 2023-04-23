From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.gio & haskellPackages.gtk Fixes
Date: Sun, 23 Apr 2023 16:28:58 +0000
Message-ID: <227690.c1519105063@nixpkgs.nixlore.dev>
In-Reply-To: <227690@nixpkgs.nixlore.dev>
References: <227690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227690#issuecomment-1519105063
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks good to me, and building `.#haskell.packages.ghc9{2,4}.g{io,tk}` works.
> 
>     * You haven’t actually split converting into pipe and adding one override into different commits, like sterni asked.
> 
>     * You have unneccessary parentheses around doJailbreak
> 
>     * The jailbreak should have a comment with a link to an upstream issue about the restrictive text bound or a link about the unreleased fix or something. If neccessary you need to open an issue like that.

check it out again.

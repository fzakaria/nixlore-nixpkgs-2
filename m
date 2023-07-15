From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: 10.01.1 -> 10.01.2
Date: Sat, 15 Jul 2023 09:17:29 +0000
Message-ID: <243316.c1636717965@nixpkgs.nixlore.dev>
In-Reply-To: <243316@nixpkgs.nixlore.dev>
References: <243316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243316#issuecomment-1636717965
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it my responsibility to merge this to staging-next, and then master after some time? From ![image](https://user-images.githubusercontent.com/752510/253731131-a046c6e1-8d71-4657-935e-59a3bcfe1d3c.png)
> 
> (https://nixos.org/manual/nixpkgs/unstable/#submitting-changes-branches)
> 
> I can see that the process is manual. And if not me, then who does it?

your PR is merged into `staging`

at some point `staging` will be branched of into `staging-next`  
`staging-next` once it passes review will be merged into master

current `staging-next` run is https://github.com/NixOS/nixpkgs/pull/241951

that will be merged into master at some point

long story short, you don't need to do anything

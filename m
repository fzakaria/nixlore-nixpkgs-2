From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 8.0.6 -> 8.1.0
Date: Sat, 15 Jan 2022 16:09:34 +0000
Message-ID: <154717.c1013708136@nixpkgs.nixlore.dev>
In-Reply-To: <154717@nixpkgs.nixlore.dev>
References: <154717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154717#issuecomment-1013708136
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 154717` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 1 package marked as broken and skipped:
> 2 packages failed to build:
> 
>     * teleport
> 
>     * terraform-providers.teleport

petgraph failed to build as a roletester dependency from the first time 🤷🏻

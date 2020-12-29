From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sslyze: 3.0.0 -> 3.1.0
Date: Tue, 29 Dec 2020 09:39:11 +0000
Message-ID: <105905.c752013128@nixpkgs.nixlore.dev>
In-Reply-To: <105905@nixpkgs.nixlore.dev>
References: <105905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105905#issuecomment-752013128
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 105905` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 3 packages failed to build:
> 10 packages built:
>
> sslyze:
>
> ```
> ERROR: Could not find a version that satisfies the requirement cryptography<3.3,>=2.6 (from sslyze)
> ERROR: No matching distribution found for cryptography<3.3,>=2.6
> ```
Thanks, fixed!

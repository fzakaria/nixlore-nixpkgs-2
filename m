From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: 5.10.1 -> 5.10.4
Date: Sun, 03 Jan 2021 08:49:34 +0000
Message-ID: <108239.c753586549@nixpkgs.nixlore.dev>
In-Reply-To: <108239@nixpkgs.nixlore.dev>
References: <108239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108239#issuecomment-753586549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 108239` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 8 packages marked as broken and skipped:
> 22 packages failed to build:
> 51 packages built:

Can we disable the module that do not build? This would make subsequent updates easier if they build failure count would be not 22.

From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] move linux packages out of all-packages
Date: Tue, 29 Jun 2021 07:58:57 +0000
Message-ID: <128134.c870369353@nixpkgs.nixlore.dev>
In-Reply-To: <128134@nixpkgs.nixlore.dev>
References: <128134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128134#issuecomment-870369353
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> eval is still failing :(
> 
> ```
> undefined variable 'linuxKernel' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-2/pkgs/top-level/all-packages.nix:20683:26
> ```

Yes, sorry! I lost a line in the rebase, should be fixed.

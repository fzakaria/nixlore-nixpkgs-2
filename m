From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/tests/vscodium-wayland: init
Date: Fri, 19 Nov 2021 22:10:12 +0000
Message-ID: <123680.c974505523@nixpkgs.nixlore.dev>
In-Reply-To: <123680@nixpkgs.nixlore.dev>
References: <123680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123680#issuecomment-974505523
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ran this once again and now it takes _only_ 150 seconds.
> 
> I had trouble merging master / rebasing master on top of this, so haven't tested with that. I guess that needs to be solved though.

tbf if you've used the old branch nothing has changed... So any speed gained or lost is either your hardware or just fluctuations.

I've rebased on master and made it a bit better, probably gonna merge it if there are no strong objections. @turion as maintainer of the test?

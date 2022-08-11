From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iosevka{,-bin}: 15.5.2 -> 15.6.3
Date: Thu, 11 Aug 2022 11:29:48 +0000
Message-ID: <185824.c1211865079@nixpkgs.nixlore.dev>
In-Reply-To: <185824@nixpkgs.nixlore.dev>
References: <185824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185824#issuecomment-1211865079
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I looked at this as 15.5.2 were failing to me. I ended moving to `-bin`.
> 
> So `-bin` built successfully, that's why you ticked it? (Just want to make sure, sorry.)

Yes.
 
> > I did by hand. Want me to rerun it?
> 
> Yes, please. Whatever dependencies that changed with this release didn't get changed in the derivation, so that may be the source of the failures (although it's weird that it would stall upon a dependency not being found as opposed to exiting, but _shrugs_). Note that the script will probably take a while to run.

Sure. Running it.

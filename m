From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/raspberrypi-builder: fix cross using buildPackages"
Date: Tue, 08 Sep 2020 18:19:41 +0000
Message-ID: <97462.c689052712@nixpkgs.nixlore.dev>
In-Reply-To: <97462@nixpkgs.nixlore.dev>
References: <97462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97462#issuecomment-689052712
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see, thanks. I'm not sure what's the right way to fix it for both though. Maybe @matthewbauer can help.

It's probably something like what @flokli did in 54129e72b461
Sadly, I don't have the time atm. to look too deep into this one.
 
> Btw you should target master and cherry-pick to `release-20.09` branch after it's merged.

Right, thanks.

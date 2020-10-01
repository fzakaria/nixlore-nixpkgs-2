From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Archive the nixpkgs-channels repository
Date: Thu, 01 Oct 2020 22:39:47 +0000
Message-ID: <99257.c702433948@nixpkgs.nixlore.dev>
In-Reply-To: <99257@nixpkgs.nixlore.dev>
References: <99257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99257#issuecomment-702433948
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > stop mirroring NixOS >= 20.09. (Also delete the nixos-20.09 branches in nixpkgs-channels. It's not released yet so we can do that.)
> > 
> > 
> > This would mean we cannot release 20.09 without this repo being archived first. That makes this a blocker.
> 
> A compromise could be to keep 20.09 in nixpkgs-channels, but not put 21.03 in nixpkgs-channels. At least that would prevent this issue from being a 20.09 blocker.

Yeah, I really wouldn't want to add another blocker on an already due release. @edolstra Do you think we could have that for 21.03? 20.09 should be ready hopefully fairly soon.

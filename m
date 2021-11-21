From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop (electron) audio not working with PipeWire
Date: Sun, 21 Nov 2021 17:37:05 +0000
Message-ID: <146887.c974861468@nixpkgs.nixlore.dev>
In-Reply-To: <146887@nixpkgs.nixlore.dev>
References: <146887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146887#issuecomment-974861468
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm running Signal-Desktop version 5.23.1, should I try to upgrade?
> 
> No, I can't reproduce with xorg on 5.32.1 so that's probably not the issue.

So this bug probably depends on Wayland and Pipewire :/ I guess I'll wait for the 21.11 release and see if the update fixes it.

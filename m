From: "jakeisnt" <jakeisnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.esy: init at 0.6.7
Date: Sat, 02 Jan 2021 00:59:34 +0000
Message-ID: <108178.c753411997@nixpkgs.nixlore.dev>
In-Reply-To: <108178@nixpkgs.nixlore.dev>
References: <108178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108178#issuecomment-753411997
X-GitHub-Login: jakeisnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm not sure where the `util-linux` -> `utillinux` change came from; I can revert that as necessary if it's not part of the process. I just followed the documentation for adding an NPM package to nixpkgs.
> 
> it comes from node2nix. Maybe we need to bump it in nixpkgs to fix [svanderburg/node2nix#213](https://github.com/svanderburg/node2nix/issues/213). Please revert it. Also I am probably going to take your PR and merge it with two other nodePackages updates.

Done! That sounds great, feel free to do so.

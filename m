From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: implement PEP 668
Date: Mon, 01 May 2023 15:53:30 +0000
Message-ID: <229166.c1529859470@nixpkgs.nixlore.dev>
In-Reply-To: <229166@nixpkgs.nixlore.dev>
References: <229166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229166#issuecomment-1529859470
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about something like this:
> 
> > `pip install` doesn't work with Nix because Nix is a purely functional package manager with a unique approach to package and environment management. Nix manages packages and dependencies in an isolated manner to provide reproducible builds and environments, whereas `pip` is a package installer for Python that works with more traditional environments.
> > To use Python with Nix, have a look at the online documentation: https://nixos.org/manual/nixpkgs/stable/#python.

(Ignore my suggestions.)

But I think it has to be related to **nixpkgs**, not Nix.
I would add a mention for NixOS also.

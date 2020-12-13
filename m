From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages: add more coc-nvim extensions
Date: Sun, 13 Dec 2020 22:51:57 +0000
Message-ID: <106621.c744082313@nixpkgs.nixlore.dev>
In-Reply-To: <106621@nixpkgs.nixlore.dev>
References: <106621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106621#issuecomment-744082313
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think what's bit more problematic is how `util-linux` is replaced with `utillinux`, undoing recent changes made in #104776.
> 
> This seems to have been fixed in node2nix with [svanderburg/node2nix#215](https://github.com/svanderburg/node2nix/pull/215), but it's not released yet.

Agreed, maybe we need to ask @svanderburg for a new release to be cut?

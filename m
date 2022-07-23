From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hedgedoc: 1.9.0 -> 1.9.4
Date: Sat, 23 Jul 2022 22:41:56 +0000
Message-ID: <178129.c1193198834@nixpkgs.nixlore.dev>
In-Reply-To: <178129@nixpkgs.nixlore.dev>
References: <178129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178129#issuecomment-1193198834
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We have to use yarn instead of npm.
> 
> @drupol [We are using yarn](https://github.com/NixOS/nixpkgs/blob/2d372784634e224c5a629d80a19705af655fbc7d/pkgs/servers/web-apps/hedgedoc/default.nix#L34), so not sure what they meant by this.

The build phase uses npm commands.

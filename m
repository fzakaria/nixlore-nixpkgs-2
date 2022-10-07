From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add documentation for the pkgs.portableService tool
Date: Fri, 07 Oct 2022 21:10:05 +0000
Message-ID: <193081.c1272089096@nixpkgs.nixlore.dev>
In-Reply-To: <193081@nixpkgs.nixlore.dev>
References: <193081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193081#issuecomment-1272089096
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit late, but something I'm missing in the documentation is how to enable portabled, since by default it's disable: https://github.com/NixOS/nixpkgs/blob/889c3a8cbc91c0d10b34ab7825fa1f6d1d31668a/pkgs/os-specific/linux/systemd/default.nix#L95

I was confused by the fact that `portableclt` is mentioned, but it took me a bit to figure how to install it.

Anyways, thanks a lot @gdamjan for adding portable services to nixos

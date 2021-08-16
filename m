From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nzbget: add declarative configuration
Date: Mon, 16 Aug 2021 16:14:08 +0000
Message-ID: <134252.r730890027@nixpkgs.nixlore.dev>
In-Reply-To: <134252@nixpkgs.nixlore.dev>
References: <134252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134252#pullrequestreview-730890027
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see how secrets can be kept out of the nix store without the scripting. Otherwise the config files could be merged in nix.

From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: fix `extra-sandbox-paths` warning
Date: Mon, 09 Nov 2020 09:56:28 +0000
Message-ID: <103137.c723903777@nixpkgs.nixlore.dev>
In-Reply-To: <103137@nixpkgs.nixlore.dev>
References: <103137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103137#issuecomment-723903777
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Config files *do* support `extra-*` so you can add to a global configuration setting in your own `~/.config/nix/nix.conf`.

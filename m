From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Mon, 04 Jan 2021 14:45:51 +0000
Message-ID: <105910.c754016374@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#issuecomment-754016374
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any opinions about the `list-generations` subcommand? I added it to this PR, because with the option to switch to a specific generation I thought it would be nice to have an overview about the main things. I guess a `(current)` tag as in `nix-env --list-generations` might be usefull as well.

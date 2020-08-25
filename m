From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The option `services.mysql.configFile' defined in `/etc/nixos/configuration.nix' does not exist
Date: Tue, 25 Aug 2020 02:25:37 +0000
Message-ID: <96176.c679464350@nixpkgs.nixlore.dev>
In-Reply-To: <96176@nixpkgs.nixlore.dev>
References: <96176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96176#issuecomment-679464350
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You're on 20.03, which doesn't have that option yet as it was only introduced afterwards. Use nixos-unstable instead or cherry-pick #81940 to get that option

Thank you.

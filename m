From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-env --upgrade` upgrades 'nix-2.3.10' to 'nix-2.3.10-x86_64-unknown-linux-musl'
Date: Fri, 16 Apr 2021 15:53:12 +0000
Message-ID: <118481.c821272806@nixpkgs.nixlore.dev>
In-Reply-To: <118481@nixpkgs.nixlore.dev>
References: <118481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118481#issuecomment-821272806
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to update nixpkgs, if you're using channels that's `nix-channel --update`. 

If you're using niv see https://nix.dev/tutorials/towards-reproducibility-pinning-nixpkgs.html

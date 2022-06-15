From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-generate-config` does not set `nixpkgs.system` (purity, flakes)
Date: Wed, 15 Jun 2022 11:44:32 +0000
Message-ID: <177664.c1156369009@nixpkgs.nixlore.dev>
In-Reply-To: <177664@nixpkgs.nixlore.dev>
References: <177664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177664#issuecomment-1156369009
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`chomp(my $system = $systemLines[0]);` *should* be the thing you're looking for? :thinking:

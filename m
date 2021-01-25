From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove go_bootstrap from all-packages.nix
Date: Mon, 25 Jan 2021 18:40:23 +0000
Message-ID: <110794.c767028319@nixpkgs.nixlore.dev>
In-Reply-To: <110794@nixpkgs.nixlore.dev>
References: <110794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110794#issuecomment-767028319
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 - Another issue is if you do nix-env -i go, you're prompted if you want go_boostrap, or a modern go version, and I think I've definitely installed go_bootstrap when I was a newbie and gotten very confused.

Edit - this may be fixed - I tried it now and got go1.15 which sounds correct.

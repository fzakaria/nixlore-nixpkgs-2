From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix does not fetch packages from the binary cache
Date: Tue, 23 Jun 2020 11:51:46 +0000
Message-ID: <91338.c648096522@nixpkgs.nixlore.dev>
In-Reply-To: <91338@nixpkgs.nixlore.dev>
References: <91338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91338#issuecomment-648096522
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that after the reboot Linux updated from `5.6.18, NixOS, 20.03.2262.2b417708c28 (Markhor)` to `5.7.2, NixOS, 20.09pre229574.0a146054bdf (Nightingale)`

So maybe something to do with a old linux kernal making packages differ from cache.nixos.org?

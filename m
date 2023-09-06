From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dorion: init
Date: Wed, 06 Sep 2023 16:26:24 +0000
Message-ID: <253572.c1708711709@nixpkgs.nixlore.dev>
In-Reply-To: <253572@nixpkgs.nixlore.dev>
References: <253572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253572#issuecomment-1708711709
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @knarkzel do the tests now.
> 
> I can test by the way what exactly needs testing?

`nix-shell -p nixpkgs-review --run "nixpkgs-review pr 253572"`

Inside folder `results/bin` you can find the binaries.

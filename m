From: "lycheese" <lycheese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client segmentation fault on nixos-unstable
Date: Mon, 12 Apr 2021 19:59:44 +0000
Message-ID: <119029.c818118038@nixpkgs.nixlore.dev>
In-Reply-To: <119029@nixpkgs.nixlore.dev>
References: <119029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119029#issuecomment-818118038
X-GitHub-Login: lycheese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am on nix version `2.4pre20210326_dd77f71` and `nix build .#nextclout-client --rebuild` is giving me an error that my path is not a flake. I am using flakes for my system configuration (devos specifically) and do not have any nix channels, if that is relevant.

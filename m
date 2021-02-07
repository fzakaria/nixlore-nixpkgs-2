From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add keepassxc
Date: Sun, 07 Feb 2021 20:04:05 +0000
Message-ID: <111642.c774751016@nixpkgs.nixlore.dev>
In-Reply-To: <111642@nixpkgs.nixlore.dev>
References: <111642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111642#issuecomment-774751016
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is some discussion here: [discourse.nixos.org/t/difference-between-ofborg-and-hydra/3235/8](https://discourse.nixos.org/t/difference-between-ofborg-and-hydra/3235/8) I'm assuming now that Hydra will run these tests when the PR is merged..?

Yes. but you should also add it to the keepassxc package itself: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/keepassx/community.nix like this: https://github.com/NixOS/nixpkgs/blob/e0d7cadb9963b97283400335a531d6a30be114ca/pkgs/tools/networking/ferm/default.nix#L30

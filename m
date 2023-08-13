From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.liquidctl: add build dependencies
Date: Sun, 13 Aug 2023 02:07:07 +0000
Message-ID: <248780.c1676187594@nixpkgs.nixlore.dev>
In-Reply-To: <248780@nixpkgs.nixlore.dev>
References: <248780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248780#issuecomment-1676187594
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 248780` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python311Packages.liquidctl
- python311Packages.liquidctl.dist
- python311Packages.liquidctl.man

  5 packages built:

- gkraken
- gnomeExtensions.freon
- liquidctl (python310Packages.liquidctl)
- liquidctl.dist (python310Packages.liquidctl.dist)
- liquidctl.man (python310Packages.liquidctl.man)

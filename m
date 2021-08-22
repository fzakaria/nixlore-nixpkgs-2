From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vips: Add optional dependencies; update to python3
Date: Sun, 22 Aug 2021 16:10:09 +0000
Message-ID: <135308.c903292026@nixpkgs.nixlore.dev>
In-Reply-To: <135308@nixpkgs.nixlore.dev>
References: <135308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135308#issuecomment-903292026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 135308` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- photoflow: log was empty

9 packages built:

- imgproxy
- joplin
- nip2
- python38Packages.pyvips
- python39Packages.pyvips
- rubyPackages.ruby-vips (rubyPackages_2_7.ruby-vips)
- rubyPackages_2_6.ruby-vips
- rubyPackages_3_0.ruby-vips
- vips

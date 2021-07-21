From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mingw-64: 6.0.0 -> 9.0.0
Date: Wed, 21 Jul 2021 04:39:02 +0000
Message-ID: <130864.c883881897@nixpkgs.nixlore.dev>
In-Reply-To: <130864@nixpkgs.nixlore.dev>
References: <130864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130864#issuecomment-883881897
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130864` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  1 package failed to build:

- nixos-install-tools

  18 packages built:

- grapejuice
- lutris
- lutris-free
- lutris-unwrapped
- pipelight
- playonlinux
- wine (winePackages.full)
- wine-staging
- winePackages.base (winePackages.stable)
- winePackages.staging
- winePackages.unstable
- wineWowPackages.base (wineWowPackages.stable)
- wineWowPackages.full
- wineWowPackages.staging
- wineWowPackages.unstable
- winetricks
- yabridge
- yabridgectl

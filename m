From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winePackages: enable mingwSupport in base build
Date: Mon, 15 Feb 2021 00:02:13 +0000
Message-ID: <113146.c778865054@nixpkgs.nixlore.dev>
In-Reply-To: <113146@nixpkgs.nixlore.dev>
References: <113146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113146#issuecomment-778865054
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113146` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- airwave

  15 packages built:

- lutris
- lutris-free
- lutris-unwrapped
- pipelight
- playonlinux
- wine (wineFull)
- wineStaging (wine-staging)
- wineStable (winePackages.base)
- winePackages.staging
- wineUnstable (winePackages.unstable)
- wineWowPackages.base (wineWowPackages.stable)
- wineWowPackages.full
- wineWowPackages.staging
- wineWowPackages.unstable
- winetricks

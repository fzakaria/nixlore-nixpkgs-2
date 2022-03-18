From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] R 4.1.2 -> 4.1.3 and rPackages bump
Date: Fri, 18 Mar 2022 15:00:54 +0000
Message-ID: <164193.c1072494828@nixpkgs.nixlore.dev>
In-Reply-To: <164193@nixpkgs.nixlore.dev>
References: <164193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164193#issuecomment-1072494828
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 164193` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- diffoscope
- python310Packages.cnvkit
- python39Packages.cnvkit

  15 packages built:

- R
- postgresql11Packages.plr
- postgresql12Packages.plr
- postgresqlPackages.plr (postgresql13Packages.plr)
- postgresql14Packages.plr
- python310Packages.rpy2
- python39Packages.rpy2
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sage
- sageWithDoc
- spark (spark3)
- spark2

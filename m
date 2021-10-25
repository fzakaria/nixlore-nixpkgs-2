From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lhapdf: 6.3.0 -> 6.4.0
Date: Mon, 25 Oct 2021 11:54:35 +0000
Message-ID: <142791.c950846398@nixpkgs.nixlore.dev>
In-Reply-To: <142791@nixpkgs.nixlore.dev>
References: <142791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142791#issuecomment-950846398
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 142791` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- fastnlo (fastnlo_toolkit)
- python38Packages.fastnlo_toolkit
- python39Packages.fastnlo_toolkit

  12 packages built:

- apfel
- apfelgrid
- applgrid
- herwig
- lhapdf (python39Packages.lhapdf)
- mcfm
- pythia
- python38Packages.lhapdf
- sacrifice
- sherpa
- thepeg
- xfitter

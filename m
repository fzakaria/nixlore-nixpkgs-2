From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arpack: unbreak on aarch64-darwin
Date: Wed, 20 Jul 2022 08:30:29 +0000
Message-ID: <182057.c1189984691@nixpkgs.nixlore.dev>
In-Reply-To: <182057@nixpkgs.nixlore.dev>
References: <182057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182057#issuecomment-1189984691
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 182057` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- hal-hardware-analyzer
- librsb
- python310Packages.scikit-tda
- python310Packages.skytemple-dtef
- python310Packages.skytemple-files
- python310Packages.skytemple-ssb-debugger
- python39Packages.scikit-tda
- python39Packages.skytemple-dtef
- python39Packages.skytemple-files
- python39Packages.skytemple-ssb-debugger
- skytemple

  4 packages failed to build:

- calculix
- gama
- minc_widgets
- octave

  8 packages built:

- arpack
- igraph
- python310Packages.explorerscript
- python310Packages.igraph
- python310Packages.kmapper
- python39Packages.explorerscript
- python39Packages.igraph
- python39Packages.kmapper

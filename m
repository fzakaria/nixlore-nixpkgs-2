From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various python libraries and tooling
Date: Sun, 26 Mar 2023 18:33:32 +0000
Message-ID: <223031.c1484181857@nixpkgs.nixlore.dev>
In-Reply-To: <223031@nixpkgs.nixlore.dev>
References: <223031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223031#issuecomment-1484181857
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 223031` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python310Packages.dm-sonnet
- python310Packages.dm-sonnet.dist
- python310Packages.keras-cv
- python310Packages.keras-cv.dist
- python310Packages.tensorflow-datasets
- python310Packages.tensorflow-datasets.dist
- python311Packages.apache-beam
- python311Packages.apache-beam.dist

  22 packages built:

- python310Packages.apache-beam
- python310Packages.apache-beam.dist
- python310Packages.ink-extensions
- python310Packages.ink-extensions.dist
- python310Packages.plotink
- python310Packages.plotink.dist
- python310Packages.pnoise
- python310Packages.pnoise.dist
- python310Packages.svgelements
- python310Packages.svgelements.dist
- vpype (python310Packages.vpype)
- vpype.dist (python310Packages.vpype.dist)
- python311Packages.ink-extensions
- python311Packages.ink-extensions.dist
- python311Packages.plotink
- python311Packages.plotink.dist
- python311Packages.pnoise
- python311Packages.pnoise.dist
- python311Packages.svgelements
- python311Packages.svgelements.dist
- python311Packages.vpype
- python311Packages.vpype.dist

From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samtools: 1.13 -> 1.17
Date: Wed, 12 Apr 2023 10:10:49 +0000
Message-ID: <225865.c1505013932@nixpkgs.nixlore.dev>
In-Reply-To: <225865@nixpkgs.nixlore.dev>
References: <225865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225865#issuecomment-1505013932
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 225865` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- platypus

  10 packages failed to build:

- python310Packages.cnvkit
- python310Packages.cnvkit.dist
- python311Packages.cnvkit
- python311Packages.cnvkit.dist
- python311Packages.htseq
- python311Packages.htseq.dist
- python311Packages.pysam
- python311Packages.pysam.dist
- truvari
- truvari.dist

  16 packages built:

- angsd
- bcftools
- deeptools
- deeptools.dist
- delly
- htslib
- mosdepth
- nimPackages.hts-nim
- octopus-caller
- python310Packages.htseq
- python310Packages.htseq.dist
- python310Packages.pysam
- python310Packages.pysam.dist
- samtools
- tebreak
- tebreak.dist

From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htslib: 1.11 -> 1.12
Date: Sat, 20 Mar 2021 18:07:26 +0000
Message-ID: <116704.c803436568@nixpkgs.nixlore.dev>
In-Reply-To: <116704@nixpkgs.nixlore.dev>
References: <116704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116704#issuecomment-803436568
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116704` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages failed to build and are new build failures:

- deeptools: log was empty
- lumpy: log was empty
- python38Packages.HTSeq: log was empty
- python38Packages.cnvkit: log was empty
- python38Packages.pysam: log was empty
- python39Packages.HTSeq: log was empty
- python39Packages.cnvkit: log was empty
- python39Packages.pysam: log was empty
- samtools: log was empty
- tebreak: log was empty
- truvari: log was empty

6 packages built:

- bcftools
- delly
- htslib
- mosdepth
- octopus-caller
- platypus

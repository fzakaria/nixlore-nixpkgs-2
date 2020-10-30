From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] samtools: 1.10 -> 1.11 , lumpy: 0.3.0 -> 0.3.1
Date: Fri, 30 Oct 2020 01:59:17 +0000
Message-ID: <100814.c719123628@nixpkgs.nixlore.dev>
In-Reply-To: <100814@nixpkgs.nixlore.dev>
References: <100814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100814#issuecomment-719123628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following report might be wrong as I hit some strange error:

Result of `nixpkgs-review pr 100814` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- deeptools
- lumpy
- python37Packages.HTSeq
- python37Packages.cnvkit
- python37Packages.pysam
- python38Packages.HTSeq
- python38Packages.cnvkit
- python38Packages.pysam
- tebreak
- truvari

  3 packages built:

- python27Packages.HTSeq
- python27Packages.pysam
- samtools

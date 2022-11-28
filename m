From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.structlog: 22.1.0 -> 22.3.0
Date: Mon, 28 Nov 2022 01:32:46 +0000
Message-ID: <202900.c1328411452@nixpkgs.nixlore.dev>
In-Reply-To: <202900@nixpkgs.nixlore.dev>
References: <202900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202900#issuecomment-1328411452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 202900` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.elastic-apm
- python39Packages.elastic-apm

  12 packages built:

- acquire (python310Packages.acquire)
- haskellPackages.nvfetcher
- nvchecker (python310Packages.nvchecker)
- nvfetcher
- python310Packages.dissect
- python310Packages.dissect-target
- python310Packages.structlog
- python39Packages.acquire
- python39Packages.dissect
- python39Packages.dissect-target
- python39Packages.nvchecker
- python39Packages.structlog

elastic-apm already fails on master

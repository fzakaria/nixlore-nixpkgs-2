From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-modules: Updated definitions of CRAN and Bioc packages.
Date: Mon, 04 Jan 2021 02:56:27 +0000
Message-ID: <108268.c753731272@nixpkgs.nixlore.dev>
In-Reply-To: <108268@nixpkgs.nixlore.dev>
References: <108268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108268#issuecomment-753731272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108268` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- rstudioWrapper: log was empty

5 packages built:

- python37Packages.rpy2
- python38Packages.rpy2
- rWrapper
- sage
- sageWithDoc

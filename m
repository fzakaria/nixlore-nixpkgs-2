From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.dpath: 2.1.3 -> 2.1.4
Date: Fri, 27 Jan 2023 17:16:17 +0000
Message-ID: <211112.c1406806782@nixpkgs.nixlore.dev>
In-Reply-To: <211112@nixpkgs.nixlore.dev>
References: <211112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211112#issuecomment-1406806782
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dvc` and `dvc-with-remotes` already broken, not affected by this change.

  2 packages failed to build:

- dvc
- dvc-with-remotes

  5 packages built:

- python310Packages.dpath
- python310Packages.yte
- python311Packages.dpath
- python311Packages.yte
- snakemake

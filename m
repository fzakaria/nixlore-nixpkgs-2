From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.einops: disable failing tests
Date: Fri, 27 May 2022 07:56:03 +0000
Message-ID: <174873.c1139373570@nixpkgs.nixlore.dev>
In-Reply-To: <174873@nixpkgs.nixlore.dev>
References: <174873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174873#issuecomment-1139373570
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 174873` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.augmax
- python39Packages.augmax
- python39Packages.elegy
- python39Packages.treex

  4 packages built:

- python310Packages.einops
- python39Packages.arviz
- python39Packages.einops
- python39Packages.xarray-einstats

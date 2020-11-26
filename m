From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlopt: 2.6.1 -> 2.7.0
Date: Thu, 26 Nov 2020 14:28:57 +0000
Message-ID: <105035.c734328660@nixpkgs.nixlore.dev>
In-Reply-To: <105035@nixpkgs.nixlore.dev>
References: <105035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105035#issuecomment-734328660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105035` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- pagmo2
- python27Packages.rpy2
- python37Packages.pygmo
- python37Packages.rpy2
- python38Packages.pygmo
- python38Packages.rpy2

  1 package built:

- nlopt

Build failures because r-hexbin fails to build on darwin.

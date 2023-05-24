From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocfft: split kernel compilation into separate derivations
Date: Wed, 24 May 2023 13:12:28 +0000
Message-ID: <230881.c1561123578@nixpkgs.nixlore.dev>
In-Reply-To: <230881@nixpkgs.nixlore.dev>
References: <230881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230881#issuecomment-1561123578
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 230881` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- hipfft
- python310Packages.torchWithRocm
- python310Packages.torchWithRocm.dev
- python310Packages.torchWithRocm.dist
- python310Packages.torchWithRocm.lib
- rocfft

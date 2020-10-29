From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Thu, 29 Oct 2020 15:41:19 +0000
Message-ID: <89793.c718838437@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#issuecomment-718838437
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the jobs in [the jobset](https://hydra.nixos.org/jobset/nixos/binutils-2.34) succeeded, but it was only `nixos/release-small.nix`. We could maybe try with `pkgs/top-level/release.nix` now.

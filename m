From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: 1.12.1 -> 1.12.2
Date: Mon, 11 Jul 2022 00:39:47 +0000
Message-ID: <180083.c1179839604@nixpkgs.nixlore.dev>
In-Reply-To: <180083@nixpkgs.nixlore.dev>
References: <180083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180083#issuecomment-1179839604
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built many hdf5-using packages, macos 10.15 & nixos x86_64 (macos builds cherry-picked back to master for testing due to unrelated breakages). Including all `.*netcdf.*` packages, `octave`, `highfive`, `opencv`, `hdf5-blosc`, `gdal`. No new failures.

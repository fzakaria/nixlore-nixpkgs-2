From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hadoop: 3.3.5 -> 3.3.6, build container executor from source
Date: Fri, 20 Oct 2023 23:36:49 +0000
Message-ID: <256449.c1773523597@nixpkgs.nixlore.dev>
In-Reply-To: <256449@nixpkgs.nixlore.dev>
References: <256449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256449#issuecomment-1773523597
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 256449` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- spark_3_2
- spark_3_3

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  13 packages built:

- hadoop (hadoop3 ,hadoop_3_3)
- hadoop2
- hadoop_3_2
- pig
- python310Packages.dask-yarn
- python310Packages.dask-yarn.dist
- python310Packages.skein
- python310Packages.skein.dist
- python311Packages.dask-yarn
- python311Packages.dask-yarn.dist
- python311Packages.skein
- python311Packages.skein.dist
- spark (spark3 ,spark_3_4)

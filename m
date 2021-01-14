From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.colorlog: 4.6.2 -> 4.7.2
Date: Thu, 14 Jan 2021 15:40:38 +0000
Message-ID: <109371.c760277620@nixpkgs.nixlore.dev>
In-Reply-To: <109371@nixpkgs.nixlore.dev>
References: <109371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109371#issuecomment-760277620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109371` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- python39Packages.abodepy

  6 packages failed to build and are new build failures:

- apache-airflow: log https://termbin.com/2sde <https://termbin.com/2sde>
- (python37Packages.apache-airflow): log was empty
- cot: log https://termbin.com/z42f <https://termbin.com/z42f>
- (python38Packages.cot): log was empty
- python37Packages.cot: log https://termbin.com/q6fs <https://termbin.com/q6fs>
- python39Packages.cot: log https://termbin.com/61i5 <https://termbin.com/61i5>

17 packages built:

- python37Packages.abodepy
- python37Packages.clldutils
- python37Packages.colorlog
- python37Packages.dask-gateway-server
- python37Packages.phonemizer
- python37Packages.segments
- python38Packages.abodepy
- python38Packages.clldutils
- python38Packages.colorlog
- python38Packages.dask-gateway-server
- python38Packages.phonemizer
- python38Packages.segments
- python39Packages.clldutils
- python39Packages.colorlog
- python39Packages.dask-gateway-server
- python39Packages.phonemizer
- python39Packages.segments

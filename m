From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 2.0.0 -> 3.0.0
Date: Wed, 27 Jan 2021 13:55:02 +0000
Message-ID: <110895.c768300840@nixpkgs.nixlore.dev>
In-Reply-To: <110895@nixpkgs.nixlore.dev>
References: <110895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110895#issuecomment-768300840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110895` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and are new build failures:

- python37Packages.intake: log https://termbin.com/yy2zp <https://termbin.com/yy2zp>
- python38Packages.intake: log https://termbin.com/4cjy <https://termbin.com/4cjy>
- python38Packages.tokenizers: log https://termbin.com/pxel <https://termbin.com/pxel>
- python38Packages.transformers: log was empty

10 packages built:

- arrow-cpp (parquet-cpp)
- python37Packages.datasets
- python37Packages.google-cloud-bigquery
- python37Packages.ibis-framework
- python37Packages.pyarrow
- python37Packages.tokenizers
- python37Packages.transformers
- python38Packages.datasets
- python38Packages.google-cloud-bigquery
- python38Packages.pyarrow

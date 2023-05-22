From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] util-linux: 2.38.1 -> 2.39, add darwin support
Date: Mon, 22 May 2023 20:02:59 +0000
Message-ID: <232713.c1557885202@nixpkgs.nixlore.dev>
In-Reply-To: <232713@nixpkgs.nixlore.dev>
References: <232713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232713#issuecomment-1557885202
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  17 packages marked as broken and skipped:

- OVMF
- OVMF.fd
- bitcoin-abc
- bitcoin-unlimited
- bitcoind-abc
- bitcoind-unlimited
- dogecoin
- dogecoind
- edk2
- edk2-uefi-shell
- litecoin
- litecoind
- nvimpager
- pivx
- pivxd
- rpi-imager
- zcash

  7 packages failed to build:

- eject
- halfempty
- python310Packages.git-annex-adapter
- python310Packages.git-annex-adapter.dist
- python311Packages.git-annex-adapter
- python311Packages.git-annex-adapter.dist
- rmlint

  37 packages built:

- bat-extras.batman
- calc
- cloud-utils
- cloud-utils.guest
- comical
- elasticsearch
- elasticsearchPlugins.analysis-icu
- elasticsearchPlugins.analysis-kuromoji
- elasticsearchPlugins.analysis-phonetic
- elasticsearchPlugins.discovery-ec2
- elasticsearchPlugins.ingest-attachment
- elasticsearchPlugins.repository-gcs
- elasticsearchPlugins.repository-s3
- elasticsearchPlugins.search-guard
- fzf-git-sh
- git-quick-stats
- git-recent
- logger
- opensearch
- openvpn_learnaddress
- solanum
- stylish
- testssl
- transcrypt
- unixtools.wall
- unnethack
- util-linux
- util-linux.bin
- util-linux.dev
- util-linux.lib
- util-linux.man
- util-linuxMinimal
- util-linuxMinimal.bin
- util-linuxMinimal.dev
- util-linuxMinimal.lib
- util-linuxMinimal.man
- vifm

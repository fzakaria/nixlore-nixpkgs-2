From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yara: 4.2.0-rc1 -> 4.2.0
Date: Thu, 10 Mar 2022 23:46:39 +0000
Message-ID: <163620.c1064629065@nixpkgs.nixlore.dev>
In-Reply-To: <163620@nixpkgs.nixlore.dev>
References: <163620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163620#issuecomment-1064629065
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 163620` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python310Packages.karton-autoit-ripper
- python310Packages.karton-config-extractor
- python310Packages.malduck
- python39Packages.karton-autoit-ripper
- python39Packages.karton-config-extractor
- python39Packages.malduck
- stacs
- volatility3

  12 packages built:

- apkid
- bash-preexec
- bats
- pdf2odt
- python310Packages.karton-yaramatcher
- python310Packages.yara-python
- python39Packages.karton-yaramatcher
- python39Packages.yara-python
- shunit2
- spyre
- yadm
- yara

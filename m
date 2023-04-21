From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yara: 4.3.0 -> 4.3.1
Date: Fri, 21 Apr 2023 21:05:43 +0000
Message-ID: <227503.c1518335481@nixpkgs.nixlore.dev>
In-Reply-To: <227503@nixpkgs.nixlore.dev>
References: <227503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227503#issuecomment-1518335481
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 227503` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- python310Packages.karton-autoit-ripper
- python310Packages.karton-autoit-ripper.dist
- python310Packages.karton-config-extractor
- python310Packages.karton-config-extractor.dist
- python310Packages.malduck
- python310Packages.malduck.dist
- python311Packages.karton-autoit-ripper
- python311Packages.karton-autoit-ripper.dist
- python311Packages.karton-config-extractor
- python311Packages.karton-config-extractor.dist
- python311Packages.malduck
- python311Packages.malduck.dist

  51 packages built:

- aaxtomp3
- acquire (python310Packages.acquire)
- acquire.dist (python310Packages.acquire.dist)
- apkid
- apkid.dist
- arch-install-scripts
- bash-preexec
- bashup-events32
- bashup-events44
- bats
- dgoss
- git-ftp
- imhex
- ix
- locate-dominating-file
- mons
- msmtp
- packcc
- pdf2odt
- pdfmm
- python310Packages.dissect
- python310Packages.dissect-target
- python310Packages.dissect-target.dist
- python310Packages.dissect.dist
- python310Packages.karton-yaramatcher
- python310Packages.karton-yaramatcher.dist
- python310Packages.yara-python
- python310Packages.yara-python.dist
- python311Packages.acquire
- python311Packages.acquire.dist
- python311Packages.dissect
- python311Packages.dissect-target
- python311Packages.dissect-target.dist
- python311Packages.dissect.dist
- python311Packages.karton-yaramatcher
- python311Packages.karton-yaramatcher.dist
- python311Packages.yara-python
- python311Packages.yara-python.dist
- s0ix-selftest-tool
- shunit2
- spyre
- stacs
- stacs.dist
- volatility3
- volatility3.dist
- wgnord
- yadm
- yara
- yaralyzer
- yaralyzer.dist
- zxfer

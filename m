From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #253760 from chivay/bootstrap-scrt"
Date: Fri, 08 Sep 2023 18:33:11 +0000
Message-ID: <254073.c1712075086@nixpkgs.nixlore.dev>
In-Reply-To: <254073@nixpkgs.nixlore.dev>
References: <254073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254073#issuecomment-1712075086
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the process documented anywhere by chance?

I think we had quite a few updates recently to the bootstrap script that did not regenerate binaries. A few examples are:
- 11c8f46850d0f56fa14c880db4e06fade3db2d67
- fed2300bea5e0451c6fe55535f0a8f471a5d8c35
- d7fe0a5548413fedb2c23d8b7d9864c99350e226
- 86ca0faff759bb28901079e643c55c3f6a4ea47d
- c6bd37a69160e7e436d9b8fba1ff12d0678ccf1a
- d29b1ecb89246c592ce53d8a8326358edec23ab0

These were just this year.

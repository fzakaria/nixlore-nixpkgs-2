From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] arrow-cpp: 9.0.1 -> 11.0.0
Date: Thu, 09 Feb 2023 21:31:58 +0000
Message-ID: <213324.c1424866488@nixpkgs.nixlore.dev>
In-Reply-To: <213324@nixpkgs.nixlore.dev>
References: <213324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213324#issuecomment-1424866488
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @veprbl Would you please test if the standard workaround of using `gcc12Stdenv` and passing `-lgcc` to `NIX_LDFLAGS` on aarch64-linux works?

This looks like quite a rabithole. Are you a user of arrow-cpp on aarch64?

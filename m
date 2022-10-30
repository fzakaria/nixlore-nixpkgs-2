From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: CEMU
Date: Sun, 30 Oct 2022 03:36:08 +0000
Message-ID: <188187.c1296088980@nixpkgs.nixlore.dev>
In-Reply-To: <188187@nixpkgs.nixlore.dev>
References: <188187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188187#issuecomment-1296088980
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all, I totally missed this issue and started my own attempt at packaging Cemu this afternoon. I even [asked](https://matrix.to/#/!KEJUbONnoBpiYKGWEq:nixos.org/$TB9Ts-RWQC6Fvggemx5SOTlM5-_ElurBIWqPw1f2ZA8?via=nixos.org&via=matrix.org&via=tchncs.de) on Matrix and searched on Discourse, but somehow still missed this one in my search. My apologies.

I opened #198590 which seems to work well for me. None of the invasive patches are required, and apart from `fmt` which requires a bump all dependencies from nixpkgs seem to work flawlessly.

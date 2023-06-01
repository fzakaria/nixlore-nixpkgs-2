From: "gngram" <gngram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [23.05]Build failure: uboot for riscv
Date: Thu, 01 Jun 2023 11:25:46 +0000
Message-ID: <235179.c1571870471@nixpkgs.nixlore.dev>
In-Reply-To: <235179@nixpkgs.nixlore.dev>
References: <235179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235179#issuecomment-1571870471
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, can't we have similar changes in binutils 2.40 so that older uboot could compile without any change? Otherwise it's OK, I have used "https://patchwork.ozlabs.org/series/283391/mbox/" patch in my UBootBuild.

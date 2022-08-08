From: "nrdsp" <nrdsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newlib-nano: Set same flags as regular newlib in cc-wrapper/gcc config
Date: Mon, 08 Aug 2022 13:23:31 +0000
Message-ID: <182187.c1208125417@nixpkgs.nixlore.dev>
In-Reply-To: <182187@nixpkgs.nixlore.dev>
References: <182187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182187#issuecomment-1208125417
X-GitHub-Login: nrdsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm that this PR fixes a similar issue [here](https://github.com/NixOS/nixpkgs/issues/185653) and [here](https://github.com/ngi-nix/riscv-phone/issues/5) with triples `riscv32-none-elf` or `riscv64-none-elf` and newlib-nano.

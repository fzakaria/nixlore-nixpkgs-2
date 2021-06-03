From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: bootstrap riscv64-linux (Step 1)
Date: Thu, 03 Jun 2021 06:12:58 +0000
Message-ID: <115406.c853596417@nixpkgs.nixlore.dev>
In-Reply-To: <115406@nixpkgs.nixlore.dev>
References: <115406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115406#issuecomment-853596417
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gentle poke. Now that [a basic NixOS system](https://github.com/NixOS/nixpkgs/issues/101651#issuecomment-852725823) is running on riscv64, I'm really looking forward to seeing this PR merged in the near future. [This script](https://gist.github.com/zhaofengli/275d1a0de14eceba90fd4e399af34b5c) starts a simple qemu-system-riscv64 VM and should help with natively building the bootstrap tools for maintainers without access to RISC-V hardware.

From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: Add QEMU wrapper to preserve argv[0]
Date: Fri, 26 Nov 2021 02:04:07 +0000
Message-ID: <143060.r816164090@nixpkgs.nixlore.dev>
In-Reply-To: <143060@nixpkgs.nixlore.dev>
References: <143060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143060#pullrequestreview-816164090
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just need more docs. It works pretty fine now.
I've started a build of riscv64 `coreutils` with binfmt from this PR. Hope it could pass tests.

Reviewed-by: oxalica <oxalica@users.noreply.github.com>

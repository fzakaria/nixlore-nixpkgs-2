From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.tensorboardx: fix darwin builds
Date: Thu, 13 Jul 2023 18:07:27 +0000
Message-ID: <242997.c1634680881@nixpkgs.nixlore.dev>
In-Reply-To: <242997@nixpkgs.nixlore.dev>
References: <242997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242997#issuecomment-1634680881
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 242997` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- piper-train
- piper-train.dist
- python310Packages.elegy
- python310Packages.elegy.dist
- python310Packages.piper-train
- python310Packages.piper-train.dist

  4 packages built:

- python310Packages.pytorch-lightning
- python310Packages.pytorch-lightning.dist
- python310Packages.tensorboardx
- python310Packages.tensorboardx.dist

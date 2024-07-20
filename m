From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: simplify building nix store image
Date: Sat, 20 Jul 2024 16:40:57 +0000
Message-ID: <241373.c2241202141@nixpkgs.nixlore.dev>
In-Reply-To: <241373@nixpkgs.nixlore.dev>
References: <241373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241373#issuecomment-2241202141
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/eval/1807756#tabs-now-fail

5 new tests succeeded.
3 new tests failed. All of them are intermittent errors that are not related to the changes. I re-tested the ones besides the Gitlab test locally. The Gitlab test succeeded on x86 now.

This is ready to merge.

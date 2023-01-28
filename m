From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_iosevka:_15.6.3_=E2=86=92_17.1.0?=
Date: Sat, 28 Jan 2023 23:40:49 +0000
Message-ID: <213243.c1407512596@nixpkgs.nixlore.dev>
In-Reply-To: <213243@nixpkgs.nixlore.dev>
References: <213243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213243#issuecomment-1407512596
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package can be customised by overriding [`privateBuildPlan`](https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/data/fonts/iosevka/default.nix#L7). I am not sure why it doesn't use `buildNpmPackage`, one for the maintainers?

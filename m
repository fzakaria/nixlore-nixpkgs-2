From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME_42_=E2=86=92_43?=
Date: Wed, 12 Oct 2022 20:36:20 +0000
Message-ID: <182618.c1276709123@nixpkgs.nixlore.dev>
In-Reply-To: <182618@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618#issuecomment-1276709123
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks quite good on Hydra now: https://hydra.nixos.org/eval/1783426?compare=1783362

Note that the `unstable` job isn't really a regression of this branch; it's new due to `trunk` not containing `aarch64-darwin`.

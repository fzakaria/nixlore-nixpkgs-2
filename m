From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/fcitx: disable
Date: Mon, 03 Oct 2022 15:58:45 +0000
Message-ID: <178041.c1265680010@nixpkgs.nixlore.dev>
In-Reply-To: <178041@nixpkgs.nixlore.dev>
References: <178041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178041#issuecomment-1265680010
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped now 🎉  Most likely thanks to PR #191540, based on a crude bisect with `nix build -f. nixosTests.fcitx --dry-run`

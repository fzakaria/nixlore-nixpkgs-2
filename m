From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fido2luks: 0.2.19 -> 0.2.20, allow discards
Date: Wed, 03 Aug 2022 06:57:11 +0000
Message-ID: <184786.r1059787102@nixpkgs.nixlore.dev>
In-Reply-To: <184786@nixpkgs.nixlore.dev>
References: <184786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184786#pullrequestreview-1059787102
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

ACK on `pkgs/tools/security/fido2luks/default.nix` part

`nixos/modules/system/boot/luksroot.nix` looks good as well, but I have no way to test.

Reviewed-by: prusnak <prusnak@users.noreply.github.com>

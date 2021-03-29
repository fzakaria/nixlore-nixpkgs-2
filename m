From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with GRUB 0.97 on a VPS
Date: Mon, 29 Mar 2021 08:23:45 +0000
Message-ID: <117669.c809178668@nixpkgs.nixlore.dev>
In-Reply-To: <117669@nixpkgs.nixlore.dev>
References: <117669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117669#issuecomment-809178668
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @Infinisil  because you're in the `git blame` of `nixos/modules/system/boot/loader/grub/grub.nix` for the line that checks for the grub version.
Also CC @nh2 because you're in the git blame of the `install-grub.pl` script.

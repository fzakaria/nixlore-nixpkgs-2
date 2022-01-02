From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modprobe.d/systemd.conf is not loaded
Date: Sun, 02 Jan 2022 13:54:49 +0000
Message-ID: <151771.c1003719928@nixpkgs.nixlore.dev>
In-Reply-To: <151771@nixpkgs.nixlore.dev>
References: <151771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151771#issuecomment-1003719928
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should add this to `nixos/modules/system/boot/modprobe.nix` and `nixos/modules/system/boot/stage-1.nix`.

cc @arivanvp

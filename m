From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Init Blackmagic Decklink driver at 12.5
Date: Fri, 08 Sep 2023 14:34:31 +0000
Message-ID: <247042.rc1319954227@nixpkgs.nixlore.dev>
In-Reply-To: <247042.patch.9b37472209d8@nixpkgs.nixlore.dev>
References: <247042@nixpkgs.nixlore.dev> <247042.patch.9b37472209d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247042#discussion_r1319954227
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -55,6 +55,8 @@
>    ./hardware/cpu/amd-sev.nix
>    ./hardware/cpu/intel-microcode.nix
>    ./hardware/cpu/intel-sgx.nix
> +  ./hardware/digitalbitbox.nix

leftover from a rebase

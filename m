From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 20 Apr 2022 07:36:42 +0000
Message-ID: <161788.c1103568725@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1103568725
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![Screenshot_nixos-2_2022-04-20_03:31:54](https://user-images.githubusercontent.com/20145996/164175188-1570f6ee-84b9-4776-aeb5-626e9e1cebfb.png)
![Screenshot_nixos-2_2022-04-20_03:44:42](https://user-images.githubusercontent.com/20145996/164177220-3bc80746-139a-4dc1-a9ca-8cc6b0a17261.png)

Unfree software selection appears to work as intended. If the user ticks the box, unfree packages will be allowed in `hardware-configuration.nix` and `nixpkgs.config.allowUnfree` is set; otherwise, unfree packages are removed.
New ISOs are uploaded

From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyprland: init
Date: Wed, 05 Apr 2023 06:16:34 +0000
Message-ID: <221730.c1496973875@nixpkgs.nixlore.dev>
In-Reply-To: <221730@nixpkgs.nixlore.dev>
References: <221730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221730#issuecomment-1496973875
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry if this is not the right place for it but could you add an analogue for `programs.sway.extraPackages`? I find this useful for having a more easy to read `configuration.nix`.

Would something like `programs.sway.wrapperFeatures.gtk`be useful for hyprland as well?

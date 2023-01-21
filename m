From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixVersions.nix_2_13: init at 2.13.1
Date: Sat, 21 Jan 2023 16:19:46 +0000
Message-ID: <211290.c1399282084@nixpkgs.nixlore.dev>
In-Reply-To: <211290@nixpkgs.nixlore.dev>
References: <211290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211290#issuecomment-1399282084
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

She update of default nix broke the tarball job and is thus blocking channels:
https://hydra.nixos.org/log/wlx6pqyzczhpzl4ips8f9gim3l3kwzqw-nixpkgs-tarball-23.05pre445417.ad161ee67ce.drv

(So far I don't get what exactly got broken there.)

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: 20190709 -> 20200821
Date: Mon, 24 Aug 2020 12:15:46 +0000
Message-ID: <95922.c679091018@nixpkgs.nixlore.dev>
In-Reply-To: <95922@nixpkgs.nixlore.dev>
References: <95922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95922#issuecomment-679091018
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke [a test](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.systemd-networkd-ipv6-prefix-delegation.x86_64-linux) and is blocking `nixos-unstable` channel.  I don't know what's wrong ATM.

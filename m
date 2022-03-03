From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: Add Olimex A20 OLinuXino Lime2 with eMMC
Date: Thu, 03 Mar 2022 15:34:08 +0000
Message-ID: <162605.c1058162949@nixpkgs.nixlore.dev>
In-Reply-To: <162605@nixpkgs.nixlore.dev>
References: <162605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162605#issuecomment-1058162949
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I made the eMMC version default, because ["Since rev. K all Lime2 boards are equipped with SPI NOR flash."](https://linux-sunxi.org/Olimex_A20-OLinuXino-Lime2#Booting_from_SPI_Flash) and I've a rev. K.

SPI NOR Flash is unrelated to eMMC. I'm not sure either what you mean by "made the eMMC version default", I don't see a default here, only a new build added. Which is fine.

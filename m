From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg: fix Bigelow & Holmes fonts license
Date: Sun, 13 Jun 2021 17:31:12 +0000
Message-ID: <126756.c860245258@nixpkgs.nixlore.dev>
In-Reply-To: <126756@nixpkgs.nixlore.dev>
References: <126756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126756#issuecomment-860245258
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said, this license[1] covers only the relatively new URW++ and Luxi fonts, not Lucida. There must have been an older agreement (because Lucida is much much older) between B&H and whoever maintained X.org at the time (MIT or the OSF), but it's not included in the current source tarballs.

[1]:  https://www.x.org/releases/current/doc/xorg-docs/License.html#Bigelow_Holmes_Inc_and_URW_GmbH_Luxi_font_license.

From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages_5_4_hardened.kernel: fix broken KConfig
Date: Thu, 01 Jun 2023 08:22:59 +0000
Message-ID: <235027.r1454877174@nixpkgs.nixlore.dev>
In-Reply-To: <235027@nixpkgs.nixlore.dev>
References: <235027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235027#pullrequestreview-1454877174
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`rtl8821ce` and `rtl8188eus-aircrack` mark kernel 5.4 hardened as broken, but I believe it is no longer the case after this PR gets merged.

Reviewed-by: erdnaxe <erdnaxe@users.noreply.github.com>

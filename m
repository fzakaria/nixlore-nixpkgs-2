From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zephyr-sdk: init at 0.16.1
Date: Thu, 14 Sep 2023 08:48:55 +0000
Message-ID: <255017.c1719028562@nixpkgs.nixlore.dev>
In-Reply-To: <255017@nixpkgs.nixlore.dev>
References: <255017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255017#issuecomment-1719028562
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please set `meta.sourceProvenance`.

I'm reading [nixpkgs manual section meta/sourceProvenance](https://nixos.org/manual/nixpkgs/stable/#sec-meta-sourceProvenance) and as far as I can tell this would be `lib.sourceTypes.binaryFirmware`. Does that sound right? :)

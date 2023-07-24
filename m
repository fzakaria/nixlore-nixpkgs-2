From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/usb-modeswitch: Rename module from usbWwan
Date: Mon, 24 Jul 2023 01:07:17 +0000
Message-ID: <244572.c1647047427@nixpkgs.nixlore.dev>
In-Reply-To: <244572@nixpkgs.nixlore.dev>
References: <244572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244572#issuecomment-1647047427
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, definitely the right thing to do, so :+1: from here.

Secondly, while we are at it, please let's change the description. "Enable this option to support USB WLAN and WWAN adapters." is really not true and doesn't say anything. It should be something along the lines of "Enable this option to support certain USB WLAN and WWAN adapters that require switching from CD storage mode to become available as network devices". Not particularly well worded - but something to that effect.

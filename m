From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi device tree overlays do not apply on 21.05
Date: Tue, 26 Apr 2022 15:49:31 +0000
Message-ID: <125354.c1109962197@nixpkgs.nixlore.dev>
In-Reply-To: <125354@nixpkgs.nixlore.dev>
References: <125354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125354#issuecomment-1109962197
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there an update on this? I'd love to get my poe fan working.

I've tried the device tree setup in https://github.com/NixOS/nixos-hardware/blob/master/raspberry-pi/4/poe-hat.nix
I've also tried a newer copy from https://github.com/raspberrypi/linux/blob/rpi-5.15.y/arch/arm/boot/dts/overlays/rpi-poe-overlay.dts

I've tried `generic-extlinux-compatible` and `raspberryPi` bootloaders but no luck so far

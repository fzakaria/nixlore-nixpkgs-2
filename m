From: "bbqsrc" <bbqsrc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 USB boot support
Date: Sun, 09 May 2021 09:40:52 +0000
Message-ID: <122130.c835766680@nixpkgs.nixlore.dev>
In-Reply-To: <122130@nixpkgs.nixlore.dev>
References: <122130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122130#issuecomment-835766680
X-GitHub-Login: bbqsrc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm USB boot works with `nixos-sd-image-21.05pre287941.54fa457b258-aarch64-linux` on 2GB and 8GB rpi4. No eeprom update was necessary, surprisingly. :)

From: "yshym" <yshym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Sun, 23 May 2021 18:22:56 +0000
Message-ID: <123725.c846604464@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-846604464
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[A bit newer release](https://github.com/raspberrypi/linux/releases/tag/raspberrypi-kernel_1.20210430-1) doesn't fix the problem. Latest revisions from both [rpi-5.11.y](https://github.com/raspberrypi/linux/tree/rpi-5.11.y) and [rpi-5.12.y](https://github.com/raspberrypi/linux/tree/rpi-5.12.y) have compilation issues

From: "LucaFulchir" <LucaFulchir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry pi4B: can't boot on usb+gpt with 4TB drive (all ok on 8G usbkey)
Date: Tue, 06 Jul 2021 08:17:06 +0000
Message-ID: <114157.c874559043@nixpkgs.nixlore.dev>
In-Reply-To: <114157@nixpkgs.nixlore.dev>
References: <114157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114157#issuecomment-874559043
X-GitHub-Login: LucaFulchir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I kind of gave up and I am using the SD for jsut the partitions for firmware + /boot
everything else is on my 4TB drives, seems to work.

Not the setup I wanted, and I have not tried again since the last report in May,

I need someone with u-boot experience, the current compiled one clearly does not support drives > 2TB

From: "natto1784" <natto1784@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 USB boot support
Date: Thu, 20 May 2021 22:46:04 +0000
Message-ID: <122130.c845529982@nixpkgs.nixlore.dev>
In-Reply-To: <122130@nixpkgs.nixlore.dev>
References: <122130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122130#issuecomment-845529982
X-GitHub-Login: natto1784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SD image works with my USB stick on Raspberry PI 4 4GB but after installing nixos and rebooting, it gets stuck on the "Starting Kernel".
Also some error "mmc1 timeout waiting for hardware interrupt" keeps getting spammed in the the first time as well as after rebooting (during the "Starting Kernel" screen), I think it has something to do with my USB stick. 
However the former issue still remains unsolved

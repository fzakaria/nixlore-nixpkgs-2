From: "collinarnett" <collinarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi device tree overlays do not apply on 21.05
Date: Tue, 02 Aug 2022 20:14:08 +0000
Message-ID: <125354.c1203169850@nixpkgs.nixlore.dev>
In-Reply-To: <125354@nixpkgs.nixlore.dev>
References: <125354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125354#issuecomment-1203169850
X-GitHub-Login: collinarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wanted to chime in with my experience on the same topic. In my case I just want to use an i2s hat which seems straight forward enough; however I was getting the same FTD_OVERLAY error as everyone else here.

I documented my experience here https://discourse.nixos.org/t/fdt-err-notfound-when-trying-to-apply-device-tree-overlay-on-raspberry-pi-4/19650

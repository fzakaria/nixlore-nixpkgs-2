From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Wed, 24 Aug 2022 17:19:04 +0000
Message-ID: <123725.c1226013922@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1226013922
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Majiir I'm afraid I can't.
I switched to https://github.com/pftf/RPi4 and install nixos like on any other uefi system. I couldn't make the bluetooth controller appear in bluetoothctl any longer (the resulting installation is probably all kinds of broken now in other ways, but I have no clue about rpis).
As I didn't end up using bluetooth I didn't notice. With the snippet above I did get it to work and was able to pair a device and didn't see any issues. I also can't experiment much because I need my rpi working for some network functions.
Sorry

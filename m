From: "LookoutHill" <LookoutHill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 USB boot support
Date: Thu, 27 Oct 2022 15:11:30 +0000
Message-ID: <122130.c1293682406@nixpkgs.nixlore.dev>
In-Reply-To: <122130@nixpkgs.nixlore.dev>
References: <122130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122130#issuecomment-1293682406
X-GitHub-Login: LookoutHill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nixos-discourse Thanks for the link back! Looking at the screenshots above my issue is surely related.

I'll try one of the build's listed above as working. I guess I could also look at getting another USB/SATA3 adapter, but my Startech USB3S2SAT3CB was purchased because it enabled the Ubuntu aarch64 image to boot properly from an SSD and run stably.

I could use access to someone who knows where to find the u-boot source package that's included in the SD image so I can compare it with the one used by Ubuntu. And it would be helpful to know if there's anything in the /boot/config.txt file that I could add to increase the logging verbosity.

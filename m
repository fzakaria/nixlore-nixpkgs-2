From: "djrmarques" <djrmarques@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Wed, 24 Apr 2024 12:21:00 +0000
Message-ID: <260754.c2074818921@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2074818921
X-GitHub-Login: djrmarques
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You've already got `boot.kernelPackages = pkgs.linuxPackages_rpi4`. RPi5 works with the rpi4 kernel in unstable branch (not 23.11 branch though).

I see.. Hopefully it will also work on 24.05 right?  But if we could all along pull the kernel from raspbian (which works on all rpis), what was the problem with supporting rpi5? Sorry for the torrent of noob questions.

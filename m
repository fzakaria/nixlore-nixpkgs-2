From: "senpro-ingwersenk" <senpro-ingwersenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Fri, 18 Jul 2025 05:44:35 +0000
Message-ID: <260754.c3086975048@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-3086975048
X-GitHub-Login: senpro-ingwersenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good morning @tobiasBora !

Thank you for the details! I have never worked with flakes, at all, since we've "established" working with `configuration.nix` so far (basically, burn the sd-image, log in via keyboard and monitor, pick up the IP, then SSH in and do the remaining setup by modifying `configuration.nix`). My goal would be to try and replicate this. But, for testing purposes, I'll give this method a shot!

Yesterday, I used SkiffOS to build an image with the `pi/5,core/nixos` configuration. 7 gigs strong and boots up. Just haven't had the chance to do much else; recently moved desks and still need to put down some ethernet here. x) So I am looking into options and alternatives...and hoping that the pi5 will, eventually, see the same support as the pi4, which was _basically_ plug-and-play (though I did add nixos-hardware - just to be safe).

Gonna give this image a shot and see how far I can get. Again, thanks for the many pointers and instructions! Much appreciated. =)

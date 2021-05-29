From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos rpi bootloader: install files for raspberry pi 4 (rpi4)
Date: Sat, 29 May 2021 18:07:24 +0000
Message-ID: <112677.c850874950@nixpkgs.nixlore.dev>
In-Reply-To: <112677@nixpkgs.nixlore.dev>
References: <112677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112677#issuecomment-850874950
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the author of this PR, I'm personally more interested in making Tow-Boot and a traditional UEFI installation the preferred way to install. This is messy business, I'd love to let Tow-Boot handle it all. I think @samueldr has done a lot of thinking to arrive at a good model with some fun paths to take things in if it goes well.

I don't really have any opinion one way or the other about this being merged as is.

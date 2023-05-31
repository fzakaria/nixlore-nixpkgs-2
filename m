From: "twitchyliquid64" <twitchyliquid64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tailscale module doesn't load TUN kernel module
Date: Wed, 31 May 2023 07:06:56 +0000
Message-ID: <235098.c1569614359@nixpkgs.nixlore.dev>
In-Reply-To: <235098@nixpkgs.nixlore.dev>
References: <235098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235098#issuecomment-1569614359
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, ive never need to specify `tun`, its always been present by default. Do you have a riced kernel or a custom kconfig perhaps?

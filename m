From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rfkill: blocked/unblocked status is not persisted across reboots
Date: Sun, 29 May 2022 20:36:10 +0000
Message-ID: <175347.c1140520596@nixpkgs.nixlore.dev>
In-Reply-To: <175347@nixpkgs.nixlore.dev>
References: <175347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175347#issuecomment-1140520596
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, here, on a certain SBC, I'm using default nixos networking, and if I use rfkill and reboot, the value for wlan is not persisted.

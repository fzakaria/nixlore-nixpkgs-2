From: "anotherdish" <anotherdish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `expressvpn` is not able to connect
Date: Fri, 14 Jul 2023 04:21:49 +0000
Message-ID: <210439.c1635247517@nixpkgs.nixlore.dev>
In-Reply-To: <210439@nixpkgs.nixlore.dev>
References: <210439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210439#issuecomment-1635247517
X-GitHub-Login: anotherdish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ya im also dealing with this issue as well. as of right now, my workaround solution is to use the "manual configuration" option of expressvpn, where you [download](https://www.expressvpn.com/setup#manual) the opvn files provided after logging into your account. Use this in combination with configuring [OpenVPN for nix](https://nixos.wiki/wiki/OpenVPN) and you should be good to go

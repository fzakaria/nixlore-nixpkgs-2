From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty, discord and possibly more not rendering on x11 with dwm
Date: Sat, 05 Nov 2022 12:21:38 +0000
Message-ID: <188494.c1304536391@nixpkgs.nixlore.dev>
In-Reply-To: <188494@nixpkgs.nixlore.dev>
References: <188494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188494#issuecomment-1304536391
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the `intel` driver is more or less deprecated these days. Years ago, switching from `intel` to `modesetting` solved many problems for me. Some information with links to relevant sources about deprecation can be found in [Arch wiki](https://wiki.archlinux.org/title/Intel_graphics#Installation) (in the blue *Note* box).

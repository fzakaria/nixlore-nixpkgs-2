From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Icons missing from Inkscape
Date: Tue, 28 Jul 2020 21:38:52 +0000
Message-ID: <94080.c665297251@nixpkgs.nixlore.dev>
In-Reply-To: <94080@nixpkgs.nixlore.dev>
References: <94080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94080#issuecomment-665297251
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aaronjanse Oh right, that commit might be for a different channel. @inquisitiv3, what nixpkgs commit are you using to build inkscape with? You mentioned that it was from 20.03, but you only have a 20.09 unstable channel.

See that now. I'm actually not sure. I just assumed before now that when installing Nix the latest stable channel was chosen. Now I'm not sure if I choose the correct Home Manager channel. :S

$ inkscape --version
```
(process:36663): Gtk-WARNING **: 23:38:03.138: Locale not supported by C library.
	Using the fallback 'C' locale.
Inkscape 0.92.5 (2060ec1f9f, 2020-04-08)
```

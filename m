From: "AsterLenas" <AsterLenas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python-3.10-qtile-0.22.1
Date: Sat, 16 Sep 2023 04:29:42 +0000
Message-ID: <252769.c1722130938@nixpkgs.nixlore.dev>
In-Reply-To: <252769@nixpkgs.nixlore.dev>
References: <252769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252769#issuecomment-1722130938
X-GitHub-Login: AsterLenas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Zemrod which display manager are you using? I tried that with Lightdm, but I get a black screen when I try to login, and then get dropped back to Lightdm after some seconds. I didn't find anything in the qtile logs, or in journalctl. Very strange. I did something similar to what you did, but with flakes

@Panadestein 
i use startx instead of a DisplayManager

but if you get thrown back into lightdm after a while, the qtile logs should show something
i recommend asking in the discord or the forum, someone there can probably help you better

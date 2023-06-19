From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devilutionx: 1.4.1 -> 1.5.0
Date: Mon, 19 Jun 2023 09:11:08 +0000
Message-ID: <238457.c1596810012@nixpkgs.nixlore.dev>
In-Reply-To: <238457@nixpkgs.nixlore.dev>
References: <238457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238457#issuecomment-1596810012
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @aanderse ! Thank you for the PR. 

Unfortunately it crashes when I start going through the menu. 

So first the intro videos play. Then after a first `Enter` in the main menu the sounds disappears, and after a second `Enter` it completely freezes. 

I can reproduce it on two different PCs, under i3 + xfce4, on both shareware and full GOG version of Diablo.

There is no error message, and nothing interesting if run with `--verbose` flag.

Can you reproduce it as well?

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeRadius with winbind/mschap for AD auth
Date: Wed, 24 May 2023 17:46:55 +0000
Message-ID: <233398.c1561688984@nixpkgs.nixlore.dev>
In-Reply-To: <233398@nixpkgs.nixlore.dev>
References: <233398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233398#issuecomment-1561688984
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The blame is a bit misleading.

I merely ~~refactored~~ rewrote the code because I did a treewide change - namely, change `finger_bsd` to `bsd-finger`.

The TODO lines were indeed written by @ sheenobu.

Sorry for not being of so much help.

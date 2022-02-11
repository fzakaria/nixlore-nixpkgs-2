From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olm: 3.2.9 -> 3.2.10
Date: Fri, 11 Feb 2022 07:50:37 +0000
Message-ID: <159044.c1035954069@nixpkgs.nixlore.dev>
In-Reply-To: <159044@nixpkgs.nixlore.dev>
References: <159044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159044#issuecomment-1035954069
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

__Edit: Unsure why ___everything___ failed; there seemed to be some conflict on my testing system. Thus, I launched another run.__

Result of `nixpkgs-review pr 159044` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages failed to build:

- chatty
- go-neb
- gomuks
- matrix-commander
- matrixcli
- mautrix-facebook
- mautrix-signal
- mautrix-telegram
- mautrix-whatsapp
- mirage-im
- mtxclient
- neochat
- nheko
- olm
- opsdroid
- pantalaimon
- pantalaimon-headless
- purple-matrix
- python310Packages.matrix-nio
- python310Packages.python-olm
- python39Packages.matrix-nio
- python39Packages.python-olm
- weechatScripts.weechat-matrix
- weechatScripts.weechat-matrix-bridge

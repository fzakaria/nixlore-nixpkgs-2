From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.asyncpg: use pytestCheckHook
Date: Mon, 27 Mar 2023 06:57:10 +0000
Message-ID: <223296.c1484601129@nixpkgs.nixlore.dev>
In-Reply-To: <223296@nixpkgs.nixlore.dev>
References: <223296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223296#issuecomment-1484601129
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 223296` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python310Packages.orm
- python310Packages.orm.dist
- python310Packages.ormar
- python310Packages.ormar.dist
- python311Packages.orm
- python311Packages.orm.dist
- python311Packages.ormar
- python311Packages.ormar.dist

  20 packages built:

- heisenbridge
- heisenbridge.dist
- mautrix-facebook
- mautrix-facebook.dist
- mautrix-googlechat
- mautrix-googlechat.dist
- mautrix-signal
- mautrix-signal.dist
- mautrix-telegram
- mautrix-telegram.dist
- python310Packages.asyncpg
- python310Packages.asyncpg.dist
- python310Packages.mautrix (python310Packages.mautrix-appservice)
- python310Packages.mautrix.dist (python310Packages.mautrix-appservice.dist)
- python311Packages.asyncpg
- python311Packages.asyncpg.dist
- python311Packages.mautrix (python311Packages.mautrix-appservice)
- python311Packages.mautrix.dist (python311Packages.mautrix-appservice.dist)
- sourcehut.listssrht
- sourcehut.listssrht.dist

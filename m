From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymanopt: fixed tests
Date: Tue, 23 May 2023 14:14:33 +0000
Message-ID: <233607.c1559488908@nixpkgs.nixlore.dev>
In-Reply-To: <233607@nixpkgs.nixlore.dev>
References: <233607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233607#issuecomment-1559488908
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @yl3dy I'd say to mark it as broken until upstream catch up. Do not hesitate to link the issue to upstream tracking of the proper required upgrades.

Wouldn't it be an eternal broken state if upstream seemingly decided to not support newer versions? It seems the case with pymanopt, [see here](https://github.com/pymanopt/pymanopt/blob/master/pyproject.toml#L40).

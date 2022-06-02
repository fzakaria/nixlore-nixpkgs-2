From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: 1.29.2 -> 2.6.0
Date: Thu, 02 Jun 2022 09:57:50 +0000
Message-ID: <175843.c1144674567@nixpkgs.nixlore.dev>
In-Reply-To: <175843@nixpkgs.nixlore.dev>
References: <175843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175843#issuecomment-1144674567
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `v2` is packaged as `docker-compose_2`, might be able to drop the `v1` derivation and rename the top-level attr?

I am not super sure about that. docker-compose 1 and 2 are totally different and 2 does not support everything 1 did.

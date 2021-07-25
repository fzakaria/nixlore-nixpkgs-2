From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: make config path configurable
Date: Sun, 25 Jul 2021 14:39:13 +0000
Message-ID: <131356.c886211528@nixpkgs.nixlore.dev>
In-Reply-To: <131356@nixpkgs.nixlore.dev>
References: <131356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131356#issuecomment-886211528
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is why I made it live under `/var/lib` rather than `/etc`. It's more like mutable state.

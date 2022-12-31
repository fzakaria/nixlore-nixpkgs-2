From: "curbengh" <curbengh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i2pd: update addressbook subscriptions
Date: Sat, 31 Dec 2022 03:52:06 +0000
Message-ID: <167109.c1368159012@nixpkgs.nixlore.dev>
In-Reply-To: <167109@nixpkgs.nixlore.dev>
References: <167109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167109#issuecomment-1368159012
X-GitHub-Login: curbengh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm quite puzzled why upstream replaced inr.i2p with reg.i2p as default. inr.i2p is still being actively updated and includes much more domains (775 vs 108). I retain inr.i2p in https://github.com/NixOS/nixpkgs/pull/208451.

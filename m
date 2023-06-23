From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: use nss matching firefox so that firefox works inside FHSEnv
Date: Fri, 23 Jun 2023 20:50:58 +0000
Message-ID: <239292.c1604946982@nixpkgs.nixlore.dev>
In-Reply-To: <239292@nixpkgs.nixlore.dev>
References: <239292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239292#issuecomment-1604946982
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure how much my review is worth since I've never touched this part of nixpkgs, but I tried this locally by cherry-picking this commit on top of `nixos-unstable` ([e603dc5](https://github.com/NixOS/nixpkgs/commit/e603dc5f061ca1d8a19b3ede6a8cf9c9fcba6cdc)) and `steam-run xdg-open https://example.com` seems to work (and it didn't before cherry-picking this).

@CobaltCause github suggested you for review :-)

but thank you for your review anyway, you confirming that it fixes the issue is very valuable !

I'll ping steam maintainers

From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Sat, 19 Aug 2023 11:07:34 +0000
Message-ID: <249297.c1684919938@nixpkgs.nixlore.dev>
In-Reply-To: <249297@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#issuecomment-1684919938
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Avaq happy to take it from here.
It looks like ofborg is passing on this PR https://github.com/NixOS/nixpkgs/pull/250115 adding just paddlepaddle.
I thought we could split this PR into 2 so that the ofborg eval would be fixed.
@Avaq let me know if that works for you.
@natsukium if you have time to review. (it's essentially just a thinly modified version of the paddlepaddle packaged here).

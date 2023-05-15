From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdwatcher: init at 2.2.4, alice-lg: init at 6.0.0, nixos/birdwatcher: init, nixos/alice-lg: init
Date: Mon, 15 May 2023 00:55:15 +0000
Message-ID: <226830.c1547054432@nixpkgs.nixlore.dev>
In-Reply-To: <226830@nixpkgs.nixlore.dev>
References: <226830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226830#issuecomment-1547054432
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's ready to get merged now, writing tests was quite a good idea since I discovered a small mistake I made in the alice-lg module which is now fixed :)

I know the tests are quite basic but should be enough to ensure both services start properly.

From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quictls: 3.0.5+quick_unstable-2022-07.05 -> 3.0.7+quic1
Date: Wed, 02 Nov 2022 16:48:02 +0000
Message-ID: <199184.c1300884044@nixpkgs.nixlore.dev>
In-Reply-To: <199184@nixpkgs.nixlore.dev>
References: <199184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199184#issuecomment-1300884044
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing it's broken on darwin? I do not have a env to test it.

I opened #199190 to fix it, it might be better to have the same behavior between the `openssl` package and this one anyway I guess.

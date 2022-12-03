From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 19 -> 20; GHC 9.0.2 -> 9.2.4
Date: Sat, 03 Dec 2022 08:03:11 +0000
Message-ID: <202022.c1336109522@nixpkgs.nixlore.dev>
In-Reply-To: <202022@nixpkgs.nixlore.dev>
References: <202022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202022#issuecomment-1336109522
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I think a `brick` update broke `nix-tree`. I would love to fix it but I'm on a vacation for another 5 days.

So if anyone has time they can override the `brick` version for `nix-tree`, otherwise you can mark it as broken and I'll publish a new release when I am back.

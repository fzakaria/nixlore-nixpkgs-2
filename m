From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IPv6 temporary addresses erroneously disabled in NixOS containers
Date: Tue, 02 Jun 2026 00:08:04 +0000
Message-ID: <250655.c4597496612@nixpkgs.nixlore.dev>
In-Reply-To: <250655@nixpkgs.nixlore.dev>
References: <250655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250655#issuecomment-4597496612
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@georgyo @rnhmjoj I think https://github.com/NixOS/nixpkgs/pull/523016 and https://github.com/NixOS/nixpkgs/pull/524281 fixed this for `eth0`. How do you want to handle it for `extraVeths`?

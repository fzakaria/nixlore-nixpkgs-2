From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: Disable runtime update checks
Date: Tue, 20 Feb 2024 19:21:23 +0000
Message-ID: <232356.c1954904510@nixpkgs.nixlore.dev>
In-Reply-To: <232356@nixpkgs.nixlore.dev>
References: <232356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232356#issuecomment-1954904510
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually i like this PR, somehow it fell through the cracks. A lot of development to get platformio running was not by me but by the `super-maintainers` of nixpkgs (Peter Hoeg, Sandro, hexa- and you) and i have hopes that continued development is not blocked because i did not respond to a ping by ofborg.

I love to have platformio at my fingertips (aka `nix-shell -p platformio`) but more than testing PRs related to the packages i maintain is pretty difficult for me right now, sorry.

I will open a PR with your change fitting into the current derivation.

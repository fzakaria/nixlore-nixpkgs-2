From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc doesn't build on Raspberry Pi 4
Date: Wed, 23 Sep 2020 19:05:17 +0000
Message-ID: <96154.c697902806@nixpkgs.nixlore.dev>
In-Reply-To: <96154@nixpkgs.nixlore.dev>
References: <96154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96154#issuecomment-697902806
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are correct in that the ghc-8.6.5 binary bootstrapping problem prevents a lot of haskell packages from compiling, but it's a different issue from what was reported here.

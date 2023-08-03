From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guix: init at 1.4.0
Date: Thu, 03 Aug 2023 22:42:38 +0000
Message-ID: <246975.c1664729268@nixpkgs.nixlore.dev>
In-Reply-To: <246975@nixpkgs.nixlore.dev>
References: <246975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246975#issuecomment-1664729268
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! I do plan it to eventually upstream the package (and the module) in nixpkgs. (I mean there is a Nix service module in Guix so why not do the same here?)

It's just that the Guix package in the overlay is not exactly complete which is why it's not in nixpkgs yet. Usable, but not complete where everything works. Also, testing the package for it to be acceptable in nixpkgs is time-consuming. Basically, I bit off more than I can chew and eventually my time was spent somewhere else. More hands on packaging it is definitely appreciated!

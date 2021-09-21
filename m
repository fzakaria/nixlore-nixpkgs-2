From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fetcher testing
Date: Tue, 21 Sep 2021 12:33:27 +0000
Message-ID: <136022.c923941862@nixpkgs.nixlore.dev>
In-Reply-To: <136022@nixpkgs.nixlore.dev>
References: <136022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136022#issuecomment-923941862
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if I tested this or just assumed it still uses `nix-build` _and_ suffers from its functor problem.

@GrahamcOfBorg build fetchgit.tests

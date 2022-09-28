From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixosTests.nixos-test-driver: init
Date: Wed, 28 Sep 2022 10:06:50 +0000
Message-ID: <157161.r1123368534@nixpkgs.nixlore.dev>
In-Reply-To: <157161@nixpkgs.nixlore.dev>
References: <157161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157161#pullrequestreview-1123368534
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is awesome.

I've refactored the nixos test expressions to be module based, requiring a small rebase of the (small) `testing-python.nix` part. I hope my suggestion is useful.

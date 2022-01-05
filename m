From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/documentation: avoid copying nixpkgs subpaths"
Date: Wed, 05 Jan 2022 11:59:40 +0000
Message-ID: <153592.c1005624556@nixpkgs.nixlore.dev>
In-Reply-To: <153592@nixpkgs.nixlore.dev>
References: <153592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153592#issuecomment-1005624556
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this with pure and restricted mode. It's probably a difference between Nix versions then.
Anyway, I think it's possible to do it by complicating the wiring, but let's merge this first.

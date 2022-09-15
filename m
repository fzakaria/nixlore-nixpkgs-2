From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Thu, 15 Sep 2022 12:45:16 +0000
Message-ID: <191171.c1248052650@nixpkgs.nixlore.dev>
In-Reply-To: <191171@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#issuecomment-1248052650
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm open to ideas on how to build type checks, but whatever we do they should work with composite types and I don't think this is currently possible without the module system

Maybe you're talking about something else, but [yants](https://code.tvl.fyi/about/nix/yants) does not use the module system at all.

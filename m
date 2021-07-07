From: "DianaOlympos" <DianaOlympos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.12.1 -> 1.12.2
Date: Wed, 07 Jul 2021 21:54:21 +0000
Message-ID: <129094.c875960058@nixpkgs.nixlore.dev>
In-Reply-To: <129094@nixpkgs.nixlore.dev>
References: <129094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129094#issuecomment-875960058
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have multiple versions, but i doubt we will want to keep multiple points versions. If moving from 1.12.1 -> 1.12.2 breaks a package, i see two possibilities. Or it is a bug in that point release, at which we upstream the issue to elixir. Or the package is marked as broken and we push forward. The package can always be fixed later.

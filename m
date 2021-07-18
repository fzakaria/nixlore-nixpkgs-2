From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Sun, 18 Jul 2021 09:32:14 +0000
Message-ID: <128749.c882028666@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-882028666
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not clear when we will be able to use this feature.

> and when time comes we could switch over to recursive nix by dropping the need for a checksum.

So we [agree](https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-880240710).

> hercules evaluation is still slower than both plain nix and hydra

Thanks for letting me know. I'll start to optimize eval soon.

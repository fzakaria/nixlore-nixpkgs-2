From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metabase: 0.38.0 -> 0.41.4
Date: Sat, 11 Dec 2021 14:24:48 +0000
Message-ID: <150151.c991661626@nixpkgs.nixlore.dev>
In-Reply-To: <150151@nixpkgs.nixlore.dev>
References: <150151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150151#issuecomment-991661626
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` happy for me, macos 10.15 & nixos x86_64. Passes nixos test.

In theory this could be fixed for stable by just switching out its internal dependency, but because we just redistribute the upstream jar that's not an option :(

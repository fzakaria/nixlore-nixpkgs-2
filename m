From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stork: 1.5.0 -> 1.6.0
Date: Fri, 03 Feb 2023 08:11:15 +0000
Message-ID: <214313.c1415301155@nixpkgs.nixlore.dev>
In-Reply-To: <214313@nixpkgs.nixlore.dev>
References: <214313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214313#issuecomment-1415301155
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is blocking from a binary from being built with `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Is there a way to ignore Rust test failures?

It's getting late here so I'm going to go to sleep, I'll look into it more tomorrow.

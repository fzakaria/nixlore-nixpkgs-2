From: "Michael-J-Ward" <Michael-J-Ward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change `types.string` error to a warning instead
Date: Fri, 11 Aug 2023 11:30:50 +0000
Message-ID: <248278.c1674599618@nixpkgs.nixlore.dev>
In-Reply-To: <248278@nixpkgs.nixlore.dev>
References: <248278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248278#issuecomment-1674599618
X-GitHub-Login: Michael-J-Ward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's useful, here's the backtrace that (I think) originates from home-manager.

https://gist.github.com/Michael-J-Ward/b9a7e4a5053481cd97a225d23340a777

And I'd like to verify an assumption of mine: should I expect `--show-backtrace` to include *some* line from my own `*.nix` files?

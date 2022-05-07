From: "Hexadecimaaal" <Hexadecimaaal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfram-engine: infinite loop on `WolframKernel`; `wolframscript` available in package but not installed
Date: Sat, 07 May 2022 04:59:46 +0000
Message-ID: <171662.c1120134742@nixpkgs.nixlore.dev>
In-Reply-To: <171662@nixpkgs.nixlore.dev>
References: <171662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171662#issuecomment-1120134742
X-GitHub-Login: Hexadecimaaal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I would like myself not to repeat the same coding here, but my bash-fu isn't nearly as good. To me this seems like something a function definition would solve, but i feel like functions are used less here in build scripts, probably because they're just objectively harder to understand (thus harder to maintain). If there's some best practice, or just smarter way to write this, please definitely let me know.

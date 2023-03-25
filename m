From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_git.llvm: run the tests on macOS
Date: Sat, 25 Mar 2023 12:15:45 +0000
Message-ID: <222220.c1483809361@nixpkgs.nixlore.dev>
In-Reply-To: <222220@nixpkgs.nixlore.dev>
References: <222220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222220#issuecomment-1483809361
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius did you mean to squash the commits you pushed? (If so, I think it's still worth noting in the commit message that this includes fixes from [00839fe](https://github.com/NixOS/nixpkgs/commit/00839fea22bfa118b3897519d3a3be0f447dbeb1), [0ee5251](https://github.com/NixOS/nixpkgs/commit/0ee52512f0fd4f5b675ba9f742a300b50adf27d3), and [abba4c3](https://github.com/NixOS/nixpkgs/commit/abba4c313bcf515aceac1c9d96c61bd78b70f090))

I have left them as-is so we can decide at the end what do we want to squash. :)
But please don't hesitate to rewrite the history accordingly.

> Also the `aarch64-linux` FileCheck fail ofborg was seeing (our motivation for bumping `llvmPackages_git` to 15 before continuing to work on it) seems to have disappeared; pretty spooky eyes.

Heh. :)

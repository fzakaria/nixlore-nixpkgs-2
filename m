From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_12: fix cross
Date: Sat, 28 Aug 2021 15:23:13 +0000
Message-ID: <128888.c907641363@nixpkgs.nixlore.dev>
In-Reply-To: <128888@nixpkgs.nixlore.dev>
References: <128888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128888#issuecomment-907641363
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just trying some things with this change, but it seems to build llvm-config for the host system, so it's _still_ not even right.  I'm going to close this.

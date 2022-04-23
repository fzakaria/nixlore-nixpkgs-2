From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mauiki index-fm 2.1.1 segfault when trying to start
Date: Sat, 23 Apr 2022 19:44:56 +0000
Message-ID: <169936.c1107638553@nixpkgs.nixlore.dev>
In-Reply-To: <169936@nixpkgs.nixlore.dev>
References: <169936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169936#issuecomment-1107638553
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A index-fm && result/bin/index` works just fine.
This is either something you changed or Qt stuff from unstable can't be run on 21.11.
PS: Please stop assigning people to random issues!

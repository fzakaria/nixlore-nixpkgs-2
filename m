From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically formatting nixpkgs
Date: Sat, 01 May 2021 15:02:55 +0000
Message-ID: <120832.c830646427@nixpkgs.nixlore.dev>
In-Reply-To: <120832@nixpkgs.nixlore.dev>
References: <120832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120832#issuecomment-830646427
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be something that is resolved by now, or doesn't apply in this context, but I recalled seeing an assertion in IRC semi-recently that nixpkgs-fmt may perpetually reformat some files.

It looks like the ~proof was https://github.com/Kiwi/lol-nix-formatter/commits/master/apache.nix but you can see the conversation as well:
- https://logs.nix.samueldr.com/nixos/2021-01-11#1610390743-1610390798;
- https://logs.nix.samueldr.com/nixos/2021-01-11#1610394873-1610395233;

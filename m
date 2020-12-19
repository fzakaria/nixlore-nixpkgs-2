From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Separate nix-index into wrapped and unwrapped versions
Date: Sat, 19 Dec 2020 17:57:47 +0000
Message-ID: <106515.c748504987@nixpkgs.nixlore.dev>
In-Reply-To: <106515@nixpkgs.nixlore.dev>
References: <106515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106515#issuecomment-748504987
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think upstream doesn't want to rely upon an unstable CLI interface of the unstable Nix - it's mostly isn't too far away from the stable Nix but you know.. I'm asking because I think my PR brings too much moving parts that will need maintenance for small to no benefit.

From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: magic-wormhole-transit-relay: Cannot get environment
Date: Sat, 19 Mar 2022 12:54:07 +0000
Message-ID: <164775.c1073004842@nixpkgs.nixlore.dev>
In-Reply-To: <164775@nixpkgs.nixlore.dev>
References: <164775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164775#issuecomment-1073004842
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, apparently the issue goes away when I set `doCheck = false;`. Weird.

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mistune: 2.0.4 -> 2.0.5
Date: Wed, 08 Feb 2023 19:28:46 +0000
Message-ID: <215225.c1423131360@nixpkgs.nixlore.dev>
In-Reply-To: <215225@nixpkgs.nixlore.dev>
References: <215225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215225#issuecomment-1423131360
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `python3.pkgs.karton-dashboard` pins 2.0.4.

@fabaff Can you check whether that pin can simply be relaxed? The package has no tests so I don't feel comfortable doing it myself.

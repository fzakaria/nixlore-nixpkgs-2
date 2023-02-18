From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xemu: cosmetic rewrite
Date: Sat, 18 Feb 2023 17:27:26 +0000
Message-ID: <216913.c1435722476@nixpkgs.nixlore.dev>
In-Reply-To: <216913@nixpkgs.nixlore.dev>
References: <216913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216913#issuecomment-1435722476
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

why split maintainer change? for clarity.

it's the formatting change that introduces a bug(?) and the fix in an *adjacent commit* that's problematic for bisection.

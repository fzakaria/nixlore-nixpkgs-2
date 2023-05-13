From: "CedricFinance" <CedricFinance@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.bayespy: add patch to fix deprecated numpy types
Date: Sat, 13 May 2023 13:23:33 +0000
Message-ID: <231662.c1546652183@nixpkgs.nixlore.dev>
In-Reply-To: <231662@nixpkgs.nixlore.dev>
References: <231662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231662#issuecomment-1546652183
X-GitHub-Login: CedricFinance
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used the patch from Debian because it removes all the deprecated types whereas the existing PR in bayespy repo doesn't.

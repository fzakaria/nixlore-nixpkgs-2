From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: 0.10.0 -> 0.12.1
Date: Tue, 16 Mar 2021 13:18:43 +0000
Message-ID: <116017.c800250707@nixpkgs.nixlore.dev>
In-Reply-To: <116017@nixpkgs.nixlore.dev>
References: <116017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116017#issuecomment-800250707
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of that is definitely just the use of `staging`, though... there's no available mac that can really make those rebuilds tolerable outside the Pro range.

I think we should probably just go ahead and let this percolate to `master` naturally, and issue darwin fixes as needed.

I still haven't figured out the LevelDB thing.

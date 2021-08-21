From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.notebook: 6.4.0 -> 6.4.3
Date: Sat, 21 Aug 2021 22:30:46 +0000
Message-ID: <135099.c903183803@nixpkgs.nixlore.dev>
In-Reply-To: <135099@nixpkgs.nixlore.dev>
References: <135099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135099#issuecomment-903183803
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the prospect for _patching_ 21.05 is good because it would require us to start compiling all the assets ourselves too and it looks like we currently rely on the prebuilt assets from the pypi tarball.

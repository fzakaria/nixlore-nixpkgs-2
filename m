From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.molecule{,-docker}: init
Date: Mon, 17 Jan 2022 07:40:26 +0000
Message-ID: <138849.c1014223901@nixpkgs.nixlore.dev>
In-Reply-To: <138849@nixpkgs.nixlore.dev>
References: <138849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138849#issuecomment-1014223901
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ansible-compat is still failing to build and the packages are now out-of-date.
I'm a bit tired of seeing this still not merged (no offence intended), so I've updated them, fixed the test and rebased unto master. Here's the [branch](https://github.com/rnhmjoj/nixpkgs/tree/init-molecule) with my changes.

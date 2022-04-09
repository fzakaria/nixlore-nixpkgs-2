From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apache-beam: 2.36.0 -> 2.37.0
Date: Sat, 09 Apr 2022 22:07:59 +0000
Message-ID: <168057.c1094131935@nixpkgs.nixlore.dev>
In-Reply-To: <168057@nixpkgs.nixlore.dev>
References: <168057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168057#issuecomment-1094131935
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bunch of these packages were already failing:
* https://github.com/NixOS/nixpkgs/issues/167520
* https://github.com/NixOS/nixpkgs/issues/167473
* https://github.com/NixOS/nixpkgs/issues/167522
* https://github.com/NixOS/nixpkgs/issues/167521

I don't think they should preclude merging this, seeing as apache-beam was broken before this PR anyhow. I'll submit follow up PRs to these other packages after this one.

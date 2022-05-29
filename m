From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python39Packages.numba-scipy: update stale substituteInPlace
Date: Sun, 29 May 2022 12:12:38 +0000
Message-ID: <174152.c1140436697@nixpkgs.nixlore.dev>
In-Reply-To: <174152@nixpkgs.nixlore.dev>
References: <174152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174152#issuecomment-1140436697
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~@fabaff have done a basic backport in  #175286, but don't know if perhaps more (all?) of  #174720 was intended to be backported~ I think the obvious answer is "yes" as arviz now depends on numpyro.

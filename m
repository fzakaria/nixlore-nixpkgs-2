From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 22.1.7 -> 22.2.0
Date: Wed, 21 Sep 2022 15:07:18 +0000
Message-ID: <192243.c1253846080@nixpkgs.nixlore.dev>
In-Reply-To: <192243@nixpkgs.nixlore.dev>
References: <192243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192243#issuecomment-1253846080
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Usually we just skip `.0`. I didn't look now, but upstream were saying that `.0` are "testing" releases.

I didn't find any reference to support such claim, they had a month freeze between -rc3 and this release. Plus, it's coming even to Debian[[1]](https://tracker.debian.org/news/1364218/accepted-mesa-2220-1-source-into-unstable/) and Fedora 37,38,ELN[[2]](https://bodhi.fedoraproject.org/updates/?packages=mesa).

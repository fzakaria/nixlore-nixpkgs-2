From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] netdata: 1.36.1 -> 1.37.1
Date: Fri, 23 Dec 2022 07:07:53 +0000
Message-ID: <207270.c1363679647@nixpkgs.nixlore.dev>
In-Reply-To: <207270@nixpkgs.nixlore.dev>
References: <207270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207270#issuecomment-1363679647
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the security related changes comes from those 2 PRs:
https://github.com/netdata/netdata/pull/14064
https://github.com/netdata/netdata/pull/14063

It might be worth checking if we can backport them.

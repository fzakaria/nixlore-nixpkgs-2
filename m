From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20211016 -> 20220823
Date: Sat, 03 Sep 2022 08:49:11 +0000
Message-ID: <188874.c1236077581@nixpkgs.nixlore.dev>
In-Reply-To: <188874@nixpkgs.nixlore.dev>
References: <188874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188874#issuecomment-1236077581
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @onny This program will not be updated, upstream, to Python 3 unless the original upstream maintainers decide to update it. Why does this mean we cannot bump the version in nixpkgs? Does it mean this program will be removed from nixpkgs altogether? I do not think this is reasonable.

Could you open an issue upstream for Python 3 support and link it in your PR?

Yeah we can do the version bump but Python 2 will soon be dropped because it is EOF

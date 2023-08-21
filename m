From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.18.17 -> 9.18.18
Date: Mon, 21 Aug 2023 20:19:03 +0000
Message-ID: <250135.c1686985594@nixpkgs.nixlore.dev>
In-Reply-To: <250135@nixpkgs.nixlore.dev>
References: <250135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250135#issuecomment-1686985594
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having spent some time bisecting `bind9` down to https://github.com/isc-projects/bind9/commit/a2c5503bba8ded457efed0cd0dfb376e828d8128 I see you already filed https://gitlab.isc.org/isc-projects/bind9/-/issues/4269.

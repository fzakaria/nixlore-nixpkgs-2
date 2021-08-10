From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: 3.1.0 -> 3.1.1
Date: Tue, 10 Aug 2021 08:49:00 +0000
Message-ID: <133329.c895849407@nixpkgs.nixlore.dev>
In-Reply-To: <133329@nixpkgs.nixlore.dev>
References: <133329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133329#issuecomment-895849407
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [This version](https://lists.nic.cz/pipermail/knot-dns-users/2021-August/002054.html) fixes several bugs and reverts one recent change in libzscanner.  It emerged that the previous implementation of how omitted TTL is interpreted is closer to what the users expect. I'm sorry for this confusion!

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] python3Packages.aiohttp: 3.6.2 -> 3.6.3; patch CVE-2021-21330
Date: Sat, 20 Mar 2021 13:20:15 +0000
Message-ID: <116568.c803317910@nixpkgs.nixlore.dev>
In-Reply-To: <116568@nixpkgs.nixlore.dev>
References: <116568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116568#issuecomment-803317910
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3.7.4.post0 is available now

Are you sure we want that version on 20.09? Patching the vulnerability seems better w.r.t. breaking changes.

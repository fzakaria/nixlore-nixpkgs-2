From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spruce: Fix build to use go_1_17 and teach go-module a trick.
Date: Sat, 05 Feb 2022 21:15:43 +0000
Message-ID: <158201.c1030700149@nixpkgs.nixlore.dev>
In-Reply-To: <158201@nixpkgs.nixlore.dev>
References: <158201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158201#issuecomment-1030700149
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll go poke upstreams - Some of the upstreams are super dead (i.e. I think one of the packages hasn't updated itself since go 1.12), I guess if upstreams don't respond we should just mark the packages broken? Or should we delete them?

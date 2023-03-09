From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-22.11] tailscale 1.32.3 -> 1.36.2
Date: Thu, 09 Mar 2023 00:16:14 +0000
Message-ID: <220127.c1461068700@nixpkgs.nixlore.dev>
In-Reply-To: <220127@nixpkgs.nixlore.dev>
References: <220127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220127#issuecomment-1461068700
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > LGTM on the backport, looks like the docstring needs updating to get CI passing (or maybe its flaky / ignorable?)
> 
> @twitchyliquid64 Do you know what it is complaining about? It's not like this PR touched any docs.

I've rebased this and now it's green. :shrug:

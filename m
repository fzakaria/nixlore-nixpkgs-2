From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: quote some shell command lines
Date: Fri, 30 Dec 2022 21:40:58 +0000
Message-ID: <208354.c1368098634@nixpkgs.nixlore.dev>
In-Reply-To: <208354@nixpkgs.nixlore.dev>
References: <208354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208354#issuecomment-1368098634
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > it's a great idea to make the calls more robust. just a thought: how about using [shlex](https://docs.python.org/3/library/shlex.html#shlex.quote) so that they are even more robust?
> 
> Sure, but I'm afraid my motivation for working on nixos/test-driver ended with making this PR. At least for now.

ok, another time for shlex then. thank you!

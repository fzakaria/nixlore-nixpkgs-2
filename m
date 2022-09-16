From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pathspec: set pyproject format
Date: Fri, 16 Sep 2022 21:22:48 +0000
Message-ID: <190845.c1249828204@nixpkgs.nixlore.dev>
In-Reply-To: <190845@nixpkgs.nixlore.dev>
References: <190845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190845#issuecomment-1249828204
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pointers are much appreciated. I'm doing more testing now locally.

As an aside, as I was building `awsebcli`, a `sphinx` test that checked that connecting to an unknown domain name was failing for me. It turns out, I have AT&T Fiber, and the router they installed uses a custom DNS server that returns some AT&T IP for unknown domain names...

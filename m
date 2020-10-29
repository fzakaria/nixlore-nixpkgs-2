From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init at 1.5
Date: Thu, 29 Oct 2020 16:21:50 +0000
Message-ID: <101933.c718865493@nixpkgs.nixlore.dev>
In-Reply-To: <101933@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933#issuecomment-718865493
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have to admit that I do not really know how to get all the other tests done locally before issuing a pull request.

What tests?

> My pull request also works for me locally and I get a working binary from my pull request.

So how do we explain [@SuperSandro2000's results](https://github.com/NixOS/nixpkgs/pull/101933#issuecomment-718037705) saying it won't build for them?

> I then tried to compile #98043 and that compiles for me locally.

So You say it compiles for you but then again someone else says my PR won't compile for them: https://github.com/NixOS/nixpkgs/pull/98043#issuecomment-717624363

How do you test your builds? Do you do a checkout of the PR? Do you use `nixpkgs-review` (It's the best way to do it)?

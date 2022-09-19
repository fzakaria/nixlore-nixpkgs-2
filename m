From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: fix static build
Date: Mon, 19 Sep 2022 19:02:48 +0000
Message-ID: <191915.c1251425561@nixpkgs.nixlore.dev>
In-Reply-To: <191915@nixpkgs.nixlore.dev>
References: <191915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191915#issuecomment-1251425561
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't know. Happy to update if it should.
> 
> It causes downstream upgrade of **18463** packages.

I guess that's a yes? So I'll rebase this on top of `staging`, and change the PR base to `staging`?

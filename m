From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] pulseview: fix hang at startup, pin boost >= 1.80
Date: Sun, 24 Sep 2023 07:08:54 +0000
Message-ID: <256967.c1732506268@nixpkgs.nixlore.dev>
In-Reply-To: <256967@nixpkgs.nixlore.dev>
References: <256967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256967#issuecomment-1732506268
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: nixpkgs master branch doesn't need to be fixed, because boost defaults to >= 1.80.

Can you add that to the commit message please? (And while at it, maybe mention that the issue is locale dependent and give an example of a failing locale/invocation?)

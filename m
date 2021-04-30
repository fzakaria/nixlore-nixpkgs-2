From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sanic: 21.3.2 -> 21.3.4; fix tests
Date: Fri, 30 Apr 2021 01:49:14 +0000
Message-ID: <120881.c829740216@nixpkgs.nixlore.dev>
In-Reply-To: <120881@nixpkgs.nixlore.dev>
References: <120881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120881#issuecomment-829740216
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went ahead and marked `pytest-sanic` as broken for the current version of `sanic`, while unbreaking it solely for `sanic`'s tests.

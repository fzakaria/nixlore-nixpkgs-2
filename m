From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.black: 20.8b1 -> 21.4b2
Date: Fri, 30 Apr 2021 08:23:56 +0000
Message-ID: <120684.c829930978@nixpkgs.nixlore.dev>
In-Reply-To: <120684@nixpkgs.nixlore.dev>
References: <120684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120684#issuecomment-829930978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if this is a good idea. I noticed this also makes 3 of the 4 currently failing tests pass.

If you don't know a nicer way to fix that we can do it like this. It's always better to be a little hacky then to not run tests.

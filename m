From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc*: Increase build timeout to 1 day
Date: Sat, 07 Nov 2020 10:00:59 +0000
Message-ID: <103008.c723425888@nixpkgs.nixlore.dev>
In-Reply-To: <103008@nixpkgs.nixlore.dev>
References: <103008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103008#issuecomment-723425888
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should we run through a smaller subset of tests for those platforms?

I don't think the time spent in tests is significant inside a ghc build.

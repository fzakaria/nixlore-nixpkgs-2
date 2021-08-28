From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repeatable fetcher tests
Date: Sat, 28 Aug 2021 08:37:42 +0000
Message-ID: <133739.c907594464@nixpkgs.nixlore.dev>
In-Reply-To: <133739@nixpkgs.nixlore.dev>
References: <133739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133739#issuecomment-907594464
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And the salt can be derived from the unsalted drv path, which is exactly what we want. See #136022

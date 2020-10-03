From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.20.1 -> 2.21
Date: Sat, 03 Oct 2020 14:54:52 +0000
Message-ID: <98471.c703116088@nixpkgs.nixlore.dev>
In-Reply-To: <98471@nixpkgs.nixlore.dev>
References: <98471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98471#issuecomment-703116088
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi! Newsboat maintainer here wave As of recently, I also co-maintain gettext-rs and gettext-sys crates, so I guess I am responsible for these build failures no matter how you look at it :)

Wow you are one responsible upstream maintainer :) Thanks for joining in!



>     2\. install GNU gettext library and point at it with `GETTEXT_DIR` or `GETTEXT_{LIB,INCLUDE,BIN}_DIR`.

I updated the PR with something that perhaps will work. @sikmir if you could recheck please :pray: .

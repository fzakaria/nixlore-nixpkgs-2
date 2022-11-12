From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ladybird: 2022-11-09
Date: Sat, 12 Nov 2022 10:08:03 +0000
Message-ID: <200495.c1312445098@nixpkgs.nixlore.dev>
In-Reply-To: <200495@nixpkgs.nixlore.dev>
References: <200495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200495#issuecomment-1312445098
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also recently tried to upgrade the package and got the same error. I suspect it's because of [this commit](https://github.com/SerenityOS/serenity/commit/ce2f1b845fbd94013e36377aaa7375466cf1241d) but didn't have time to try patch-reverting it.

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mips64-linux: declare it an n32 ABI target
Date: Fri, 23 Jun 2023 10:16:37 +0000
Message-ID: <237815.c1604059358@nixpkgs.nixlore.dev>
In-Reply-To: <237815@nixpkgs.nixlore.dev>
References: <237815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237815#issuecomment-1604059358
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At the risk of stating the obvious `mips64-linux` (and `mips64el-linux`) is already an ...:

Wow that was not obvious to me; thank you for letting me know!

>  It would be nice if predicate did not lie at least for these mips64-unknown-linux-gnu / mips64el-unknown-linux-gnu cases.

I totally agree.  Trying to figure out where things went wrong here.

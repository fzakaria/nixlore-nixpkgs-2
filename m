From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notcurses: init at 2.1.0
Date: Thu, 17 Dec 2020 21:33:28 +0000
Message-ID: <106993.c747715299@nixpkgs.nixlore.dev>
In-Reply-To: <106993@nixpkgs.nixlore.dev>
References: <106993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106993#issuecomment-747715299
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On 08:58 17.12.20, xaverdh wrote: Really interesting project! Should this be split into a `dev` output for the library part and `bin` for the binaries maybe?
> We could probably do that even thought I do not see much of a benefit (yet). It is mostly being used as library (I suppose?) and the binaries are mostly examples? Either way works for me.

I think the `notcurses-view` might be useful on its own, but yes this can wait until the library / project is more widely used.

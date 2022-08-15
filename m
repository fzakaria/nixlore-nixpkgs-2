From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specifying a custom emacs executable for the exwm.nix service
Date: Mon, 15 Aug 2022 14:31:27 +0000
Message-ID: <99424.c1215080714@nixpkgs.nixlore.dev>
In-Reply-To: <99424@nixpkgs.nixlore.dev>
References: <99424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99424#issuecomment-1215080714
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why this was never solved or refered to a workaround, it seems a very important problem.

I would like to be able to use xwidgets, which seems to be very useful for exwm, the overlap of emacs users that want to use xwidgets and use exwm is probably 90%.

I would go so far if that is to complicated to just add xwidgets support by default would there be any negative? If you don't use a package that uses xwidgets the routines get not used the only disadvantage would be minimal more compile time and a maybe slightly bigger emacs package?

So to sum it up again because this was not solved in 2 years I am not hopeful it will be fixed in the next days/weeks/months either, but any explanation why exwm not adds the --with-xwidgets compile toggle?

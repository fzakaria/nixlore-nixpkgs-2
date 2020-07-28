From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: fixup of 322d13e
Date: Tue, 28 Jul 2020 09:38:40 +0000
Message-ID: <94046.c664924749@nixpkgs.nixlore.dev>
In-Reply-To: <94046@nixpkgs.nixlore.dev>
References: <94046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94046#issuecomment-664924749
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I also get ERR_FAILED but this has nothing to do with qutebrowser. It's related to the recent merge of staging and I'm currently running git bisect.
> 
> Yeah, It happens even after reverting my commit. I keep getting inconsistent results with `git bisect`.
> @dotlambda did you have any luck?

I'm building qtbase, that can take ages on my machine.

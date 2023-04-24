From: "kangaroo" <kangaroo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoPatchelfHook does not understand dlopen()
Date: Mon, 24 Apr 2023 19:54:00 +0000
Message-ID: <225963.c1520742548@nixpkgs.nixlore.dev>
In-Reply-To: <225963@nixpkgs.nixlore.dev>
References: <225963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225963#issuecomment-1520742548
X-GitHub-Login: kangaroo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please CC me on stuff like this (after merging if you like).
> 
> I... kinda didn't want to distract you _at that moment_ from working on more important regressions. Just like I haven't so far mentioned that `gccgo` and `fastStdenv` broke, probably also due to that boostrapping change.

@vcunat did you fix the gccgo breakage yet, before I start looking into it?

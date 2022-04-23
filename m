From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica: Could not initialize GLX
Date: Sat, 23 Apr 2022 13:26:09 +0000
Message-ID: <169630.c1107471892@nixpkgs.nixlore.dev>
In-Reply-To: <169630@nixpkgs.nixlore.dev>
References: <169630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169630#issuecomment-1107471892
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > [#66755 (comment)](https://github.com/NixOS/nixpkgs/issues/66755#issuecomment-657305962)
> > > 
> > > 
> > > `QT_XCB_GL_INTEGRATION=none` makes it work, but it used to work without it in the past(1-2months ago) using the exact same version of Mathematica. I am using sway, that might be important.
> > 
> > 
> > Could you provide a git hash of the nixpkgs repo from which you installed Mathematica? I can try that out here. Because I did not find `fc696dbcf8d` in my earlier attempt.
> 
> [ff9efb0](https://github.com/NixOS/nixpkgs/commit/ff9efb0724de5ae0f9db9df2debefced7eb1571d)

It is strange, still cannot reproduce.

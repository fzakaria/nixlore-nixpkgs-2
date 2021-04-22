From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Thu, 22 Apr 2021 02:50:47 +0000
Message-ID: <117881.c824499431@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-824499431
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > From my excessively jaded view, I would of course prefer to make added Julia 1.0 testing only mandatory on x86_64-linux…
> 
> I am sympathetic to this, but I think v1.0.5 should work on macOS. @samuela: Since OfBorg got stuck yesterday and never got around to it, do you mind stepping in and “playing buildbot” for the julia_10 expression?

Yeah I'm happy to pitch in some cpu cycles, just let me know what you'd like built. I haven't tested it but https://github.com/sickcodes/Docker-OSX may be worth a shot as well. It's may be faster than my underpowered macbook.

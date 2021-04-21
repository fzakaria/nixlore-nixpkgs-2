From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Wed, 21 Apr 2021 15:56:45 +0000
Message-ID: <117881.c824173632@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-824173632
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From my excessively jaded view, I would of course prefer to make added Julia 1.0 testing only mandatory on x86_64-linux…

I am sympathetic to this, but I think v1.0.5 should work on macOS. @samuela: Since OfBorg got stuck yesterday and never got around to it, do you mind stepping in and “playing buildbot” for the julia_10 expression?

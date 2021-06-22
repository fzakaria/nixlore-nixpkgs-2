From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmpi: build fails on aarch64-darwin
Date: Tue, 22 Jun 2021 00:46:02 +0000
Message-ID: <127608.c865439177@nixpkgs.nixlore.dev>
In-Reply-To: <127608@nixpkgs.nixlore.dev>
References: <127608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127608#issuecomment-865439177
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would that fix the issue for you or do you require Fortran?

I actually have no idea if I require Fortran. I mean, presumably it's enabled for some reason, so I'm a little wary of disabling it on only one platform/arch combination: that feels like an atypical workaround.

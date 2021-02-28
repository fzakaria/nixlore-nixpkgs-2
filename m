From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa: 0.9.0 -> unstable-2021-01-14
Date: Sun, 28 Feb 2021 16:34:54 +0000
Message-ID: <114550.c787479822@nixpkgs.nixlore.dev>
In-Reply-To: <114550@nixpkgs.nixlore.dev>
References: <114550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114550#issuecomment-787479822
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why would you want to use the old version of exa?

*I* wouldn't but there must be a reason why the developers haven't released the current unstable version yet and some people value stability more than I do.  
Keep in mind that this PR will make it into nixos-stable in ~3 months which will likely not have unstable updates backported to it.

There isn't any maintenance overhead here either as the only maintenance that would have to be done to the old version would be replacing it with something very similar to the unstable one once a new version becomes available.

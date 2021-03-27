From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angelfish: init at 1.8.0
Date: Sat, 27 Mar 2021 20:23:03 +0000
Message-ID: <115368.c808797363@nixpkgs.nixlore.dev>
In-Reply-To: <115368@nixpkgs.nixlore.dev>
References: <115368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115368#issuecomment-808797363
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it could also come from any of the environment implcitly wrapped around any of the other components up to the plasma shell desktop.

It would be nice to figure out the basic underlying issue, since it would be great to allow cross-pollination to happen, and have plasma mobile apps working fine under phosh, and the other way around.

(Note: figuring this out is not a blocker for this PR!)

As far as I'm concerned, angelfish seems to work as designed. I'd like to see other people review the packaging too.

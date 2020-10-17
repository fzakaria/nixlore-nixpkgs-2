From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated for 3+ weeks
Date: Sat, 17 Oct 2020 18:44:34 +0000
Message-ID: <100849.c711063550@nixpkgs.nixlore.dev>
In-Reply-To: <100849@nixpkgs.nixlore.dev>
References: <100849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100849#issuecomment-711063550
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://status.nixos.org/ reports green across the board at the time of writing. I remember reading somewhere (maybe IRC?) that `nixpkgs-channels` is deprecated -- could be that it finally stopped being pushed to? If this is the case, maybe the repo should be archived, though.

All the release branches now exist in this repo (`nixpkgs`), so you can see that `nixos-unstable` points to the same revision as s.no.o (and indeed clicking on the revision links to here instead of `nixpkgs-channels`).

EDIT: (Unlabelling channel blocker, because it's not.)

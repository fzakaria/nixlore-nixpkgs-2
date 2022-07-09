From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.resampy: 0.3.0 -> 0.3.1
Date: Sat, 09 Jul 2022 16:23:30 +0000
Message-ID: <180867.c1179569534@nixpkgs.nixlore.dev>
In-Reply-To: <180867@nixpkgs.nixlore.dev>
References: <180867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180867#issuecomment-1179569534
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tts broke via https://github.com/NixOS/nixpkgs/pull/176417

> Since it is just a patch release, I doubt that much will break,

Yeah, except version pins. Really a bump better left for python-updates, since nixpkgs-review obviously is unfeasible.

From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus-prime-lite : 20.1.1.720 -> 22.1std.0.915
Date: Sat, 11 Feb 2023 14:05:57 +0000
Message-ID: <204401.c1426778533@nixpkgs.nixlore.dev>
In-Reply-To: <204401@nixpkgs.nixlore.dev>
References: <204401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204401#issuecomment-1426778533
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this diff is a little more than changed `version` and `sha256`, can you please say something about it in the commit message?

Or perhaps the commit can be split in two (refactor + bump)? (As long as it doesn't break git bisect.)

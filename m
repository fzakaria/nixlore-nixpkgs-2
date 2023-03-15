From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: 0.22.0 -> 0.30.4
Date: Wed, 15 Mar 2023 13:09:32 +0000
Message-ID: <217546.c1469981730@nixpkgs.nixlore.dev>
In-Reply-To: <217546@nixpkgs.nixlore.dev>
References: <217546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217546#issuecomment-1469981730
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since `0.30.x` has a lot of breaking changes, should we do something about it, like having two versions for the time being?

> I'm not certain if there is an "official" policy for cases like this.

This was probably a good case for having these changes mentioned/added to the release-notes.

For unstable users like me, it's easy to find out this PR broke their setup and see the giant jump in versions. But when people change to 22.11 -> 23.05, they'll go nuts as usual.

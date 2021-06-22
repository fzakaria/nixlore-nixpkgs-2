From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] haskellPackages: update stackage and hackage
Date: Tue, 22 Jun 2021 12:31:14 +0000
Message-ID: <127438.c865942575@nixpkgs.nixlore.dev>
In-Reply-To: <127438@nixpkgs.nixlore.dev>
References: <127438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127438#issuecomment-865942575
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> please don‘t just bump Hackage before coordinating with the person opening the haskell-updates PR.

Noted. This time I had to make 4 releases, and based on the commits in the PR I inferred running those scripts was the way to go. Next time I'll ask.

Instead of the automatic commits, is `git add --patch` a good way to do it in the future?

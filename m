From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: Delegate permissions to parent dataset if target is missing
Date: Mon, 27 Sep 2021 17:05:24 +0000
Message-ID: <138742.r764536910@nixpkgs.nixlore.dev>
In-Reply-To: <138742@nixpkgs.nixlore.dev>
References: <138742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138742#pullrequestreview-764536910
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@etu, I think it's more readable for other potential reviewers to squash the `fixup!` commit (`git rebase -i @^`) and force push the new commit, in order to only propose orthogonal commits. Github Web users will still be able to see the changes between force-pushes if they want.

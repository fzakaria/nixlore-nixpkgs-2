From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nhentai: init -> 0.4.16
Date: Wed, 25 Aug 2021 14:55:35 +0000
Message-ID: <135489.c905577310@nixpkgs.nixlore.dev>
In-Reply-To: <135489@nixpkgs.nixlore.dev>
References: <135489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135489#issuecomment-905577310
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will be great to squash all your commits into exactly 2 commits and follow [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) when writing commit messages. You can use [`git rebase`](https://docs.github.com/en/get-started/using-git/about-git-rebase) to do this.
- `maintainers: add travisdavis-ops` for changes made in `maintainers/maintainer-list.nix`.
- `nhentai: init at 0.4.16` for all other changes (i.e. the package addition).

Thank you!

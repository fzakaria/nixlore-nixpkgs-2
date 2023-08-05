From: "akgrant43" <akgrant43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add GlamorousToolkit package
Date: Sat, 05 Aug 2023 16:47:28 +0000
Message-ID: <240139.c1666551901@nixpkgs.nixlore.dev>
In-Reply-To: <240139@nixpkgs.nixlore.dev>
References: <240139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240139#issuecomment-1666551901
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did an interactive rebase on the branch from which the PR is sourced: https://github.com/akgrant43/nixpkgs/tree/glamoroustoolkit-initial, e.g.

```
$ git status
On branch glamoroustoolkit-initial
Your branch is up to date with 'akgrant43/glamoroustoolkit-initial'.
...

$ git rebase -i HEAD~14
```

So the commit shows a single entry for today: https://github.com/akgrant43/nixpkgs/commits/glamoroustoolkit-initial

I think the issue is that I merged master back in to `glamoroustoolkit-initial` between the initial set of commits from 3 weeks ago and today's work.

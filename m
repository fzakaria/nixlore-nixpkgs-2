From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dupeguru: Fix build
Date: Wed, 30 Sep 2020 06:41:03 +0000
Message-ID: <99076.c701191235@nixpkgs.nixlore.dev>
In-Reply-To: <99076@nixpkgs.nixlore.dev>
References: <99076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99076#issuecomment-701191235
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please follow [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md?rgh-link-date=2020-09-29T13%3A13%3A14Z) and [manual#submitting-changes-making-patches ](https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches) and squash the fix-up commits.

Done.

But in no way I can read from CONTRIBUTING that fixup commits should be squashed. And I would assume nobody picks that up from the sentence "If you have commits pkg-name: oh, forgot to insert whitespace: squash commits in this case. Use git rebase -i." in the manual either (it's quite hidden).

Also, you started making code suggestions, where you have to expect people pushing the "commmit" button resulting in a commit to the PR... :man_shrugging: And I don't really understand what's the point, since one can simply squash when merging here on GitHub, avoiding re-evaluation of ofborg?!

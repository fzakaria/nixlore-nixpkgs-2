From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] melody: init at 2.2.1
Date: Mon, 14 Sep 2020 20:59:23 +0000
Message-ID: <97995.r488128048@nixpkgs.nixlore.dev>
In-Reply-To: <97995@nixpkgs.nixlore.dev>
References: <97995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97995#pullrequestreview-488128048
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello, and thanks for contributing your first package to ``nixpkgs``!

I have several comments, mostly formatting & style.

1. Separate out adding yourself as a maintainer to a separate commit. ``git reset --soft HEAD~1``, then commit them separately.
2. Several comments in code body.

My standard review checklist:
* [ ] Diff needs some improvement
* [ ] Maintainer commit needs separated
* [x] Builds via nix-review:

```
https://github.com/NixOS/nixpkgs/pull/97995
1 package built:
melody
```

From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-quick-stats: 2.1.6 -> 2.1.7
Date: Thu, 01 Apr 2021 14:13:28 +0000
Message-ID: <118214.r626313362@nixpkgs.nixlore.dev>
In-Reply-To: <118214@nixpkgs.nixlore.dev>
References: <118214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118214#pullrequestreview-626313362
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118214#issuecomment-811928884)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...~/nixpkgs]$ ../.cache/nixpkgs-review/pr-118214/results/git-quick-stats/bin/git-quick-stats
 Generate:
    1) Contribution stats (by author)
    2) Contribution stats (by author) on a specific branch
    3) Git changelogs (last 20 days)
[...]
Please enter a menu option or press Enter to exit.
> ^C
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>

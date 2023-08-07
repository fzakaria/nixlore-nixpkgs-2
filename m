From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ucblogo: init at 6.2.2
Date: Mon, 07 Aug 2023 21:41:32 +0000
Message-ID: <204748.r1566171906@nixpkgs.nixlore.dev>
In-Reply-To: <204748@nixpkgs.nixlore.dev>
References: <204748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204748#pullrequestreview-1566171906
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Great work so far!

In addition to the comments below, please fix the current merge conflict by rebasing this pull request on top of master, and squash all the ucblogo related commits into a single `init at` commit. Finally you can push the changes using `git push --force-with-lease` 

Here are two decent guides: 
* https://garrytrinder.github.io/2020/03/squashing-commits-using-interactive-rebase
* https://www.sitepoint.com/git-interactive-rebase-guide/

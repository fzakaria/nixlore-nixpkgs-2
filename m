From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qc: init at 0.0.4
Date: Wed, 03 May 2023 13:08:53 +0000
Message-ID: <226157.c1533004101@nixpkgs.nixlore.dev>
In-Reply-To: <226157@nixpkgs.nixlore.dev>
References: <226157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226157#issuecomment-1533004101
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Squash manually all the commits to one： `qc: init at 0.0.4‘， add totoroot as maintainer/improve ldflags don't need a separate commit

I understand all that, @wineee. But at the intial state of the PR I wasn't registered as maintainer on nixpkgs, so I merged master into my PR branch later on. Should I squash the master-merge too? I don't really know how to leave out something in a squash. Maybe it's better I create a new PR? I can cherry-pick commits into a new branch...

And so out of curiosity, why just don't use the GitHub feature to squash pull requests (instead of merging them) and give it the name `qc: init at 0.0.4`? Wouldn't that solve all issues?

From: "Jauchi" <Jauchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] modules/zabbix-agent: Improve examples
Date: Sun, 21 Nov 2021 08:36:26 +0000
Message-ID: <146661.c974776053@nixpkgs.nixlore.dev>
In-Reply-To: <146661@nixpkgs.nixlore.dev>
References: <146661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146661#issuecomment-974776053
X-GitHub-Login: Jauchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Jauchi please try rebase instead of merging master into your branch.

Sorry, I'm new to git...
The issue is the commits 8a21122 and 6647983, right?
That happened because I did `git pull` on my machine. So, instead of doing `git pull`, I should use `git rebase`?
I just found https://nixos.org/manual/nixpkgs/stable/#submitting-changes-making-patches but I made this change on my master branch (in the forked repo). Should I just start over with a new fork/pull request, or does that cause unnecessary work on your side?
I also don't see a way to remove commits from the pull request...

From: "JohnJohnstone" <JohnJohnstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-blezz: init at unstable-2022-09-07
Date: Wed, 15 May 2024 06:44:54 +0000
Message-ID: <221729.c2111704046@nixpkgs.nixlore.dev>
In-Reply-To: <221729@nixpkgs.nixlore.dev>
References: <221729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221729#issuecomment-2111704046
X-GitHub-Login: JohnJohnstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Not sure how to squash my commits, I have done it before but likely due to error on my part I have other people commits in between my own and since this is a few years old I cant even find my commit in the tool i use for git. I could just make a new pull request? Any help would be much appreciated
> 
> To squash your commits you can type `git rebase -i 2903f85`, this will open up your editor with a collection of your last serval commits. Leave the commit titled `rofi-blezz: Init at unstable-2022-09-07` as `pick rofi-blezz: Init at unstable-2022-09-07` whilst changing the other commits to say `s commit-name`. Then you will have to force push to this branch `git push -f`.

Thank You, Commit History should be fixed now.

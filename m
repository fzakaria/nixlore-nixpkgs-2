From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] netatalk 3.1.13 -> 3.1.13_3
Date: Thu, 13 Oct 2022 16:02:28 +0000
Message-ID: <193550.c1277844063@nixpkgs.nixlore.dev>
In-Reply-To: <193550@nixpkgs.nixlore.dev>
References: <193550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193550#issuecomment-1277844063
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please squash commits
> 
> Please be helpful and encourage contributors?
> 
> is there a way to do that on existing pull requests, or do I have to rebase and squash and make a new pull request?

Existing pull requests are completely fine to modify. You can squash commits by checking out the branch locally and use `git rebase -i origin/master` (`squash` operation instead of the `pick` one)

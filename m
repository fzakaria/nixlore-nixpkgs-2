From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added dependency to systemd
Date: Wed, 23 Nov 2022 22:59:34 +0000
Message-ID: <199425.c1325747630@nixpkgs.nixlore.dev>
In-Reply-To: <199425@nixpkgs.nixlore.dev>
References: <199425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199425#issuecomment-1325747630
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great!

Next, among other things, that "Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)." checkbox in the PR template is meant to encourage good, uniform commit messages.  So please skim that, look at the commit messages of [some other commits in that place](https://github.com/NixOS/nixpkgs/commits/master/nixos/modules/installer/tools), change your commit message to follow those conventions (concretely: such as with `git commit --amend`), and force push again.

And thanks for bearing with the get-to-know-the-project-conventions first-PR back-and-forth.  :)

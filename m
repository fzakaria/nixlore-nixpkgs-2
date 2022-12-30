From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 7.5.1 -> 7.5.2
Date: Fri, 30 Dec 2022 13:34:59 +0000
Message-ID: <208185.c1367922995@nixpkgs.nixlore.dev>
In-Reply-To: <208185@nixpkgs.nixlore.dev>
References: <208185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208185#issuecomment-1367922995
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why does it not go into master directly?
> 
> Per the [staging workflow](https://github.com/NixOS/rfcs/blob/master/rfcs/0026-staging-workflow.md?rgh-link-date=2022-12-29T20%3A44%3A53Z) it appears this is where security fixes go since this is a stabilization fix that will be backported to 22.11.

less than 500 rebuilds can go in to master

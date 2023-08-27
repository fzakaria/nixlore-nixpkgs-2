From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clac: 0.3.3 -> 0.3.3-unstable-2021-09-06
Date: Sun, 27 Aug 2023 22:03:11 +0000
Message-ID: <251838.c1694772213@nixpkgs.nixlore.dev>
In-Reply-To: <251838@nixpkgs.nixlore.dev>
References: <251838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251838#issuecomment-1694772213
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The program doesn't have an `--version` option or any version numbers in the source code.

I'm not really talking about the version number format itself, I think that's fine. But the commit message says `0.3.3.20190906` while the code says `0.3.3.20210906`. You'll need to amend/rebase your commit, and edit the title to match them up with the version in the code.

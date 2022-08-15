From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octoprint: 1.8.1 -> 1.8.2
Date: Mon, 15 Aug 2022 16:15:11 +0000
Message-ID: <185826.c1215271095@nixpkgs.nixlore.dev>
In-Reply-To: <185826@nixpkgs.nixlore.dev>
References: <185826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185826#issuecomment-1215271095
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

good question. Can't really tell from github. The commit is from 6 days ago for `1.8.2` which is older than this PR. So theoretically, it shouldn't have changed. But with force-pushing, you can't really tell (right?). 

I verified the commit ID from their official github page and it matches `nix-prefetch-github` so I added a commit with the changed `sha256`

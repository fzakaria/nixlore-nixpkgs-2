From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tageditor: 3.3.10 -> 3.7.5
Date: Sat, 10 Sep 2022 09:16:20 +0000
Message-ID: <190151.c1242678163@nixpkgs.nixlore.dev>
In-Reply-To: <190151@nixpkgs.nixlore.dev>
References: <190151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190151#issuecomment-1242678163
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, it's mess up, i can't deal with multiple commits in one pull request.

Use `git commit --fixup=<commit-hash>` and then run `git rebase --interactive --autosquash`. Try to use shell completion for commit hashes.

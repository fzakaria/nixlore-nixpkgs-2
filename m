From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.20.1 -> 2.21
Date: Thu, 01 Oct 2020 16:15:32 +0000
Message-ID: <98471.c702244053@nixpkgs.nixlore.dev>
In-Reply-To: <98471@nixpkgs.nixlore.dev>
References: <98471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98471#issuecomment-702244053
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar unless you're collaborating with others, please avoid pushing PRs to nixpkgs/nixos
>
> it's common for me to "reset" an experiment by doing `git checkkout pk<tab>`, and now it defaults to this branch each time

Yea I know! I noticed that only after the PR was open and had reviews. Sorry :grimacing: . I will write a pre-push hook to avoid it, and remember to delete the branch if/when this PR is merged / closed.

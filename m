From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-telegram-bot: 13.5 -> 13.6
Date: Sat, 19 Jun 2021 15:45:25 +0000
Message-ID: <126258.c864422682@nixpkgs.nixlore.dev>
In-Reply-To: <126258@nixpkgs.nixlore.dev>
References: <126258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126258#issuecomment-864422682
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged into my local working tree for python-unstable. Thank you.

> Also note that there is the unused argument of isPy3k, as @r-rmcgibbo said

Dropped

> Could you move the update to cachetools to a different PR and add a line similar to --replace 'APScheduler==3.6.3' 'APScheduler' but for cachetools?

Please open a separate pull request if you think this should be done.

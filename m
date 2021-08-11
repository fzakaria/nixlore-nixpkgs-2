From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash: upgrade default version to 5
Date: Wed, 11 Aug 2021 12:03:21 +0000
Message-ID: <133495.c896767765@nixpkgs.nixlore.dev>
In-Reply-To: <133495@nixpkgs.nixlore.dev>
References: <133495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133495#issuecomment-896767765
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

related: #131681

please update the PR title to match contributing, the same as the last one would do.

Also FYI you can make a new separate branch and push it over the one you were using for the last PR
`git push <remote> <branch with new changes>:<branch you are pushing to> `

e.g. `git push origin upgrade_bash:bash_default_upgrade --force`

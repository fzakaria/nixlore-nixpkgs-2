From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add osxkeychainSupport option
Date: Sat, 13 Feb 2021 11:20:15 +0000
Message-ID: <112503.c778602321@nixpkgs.nixlore.dev>
In-Reply-To: <112503@nixpkgs.nixlore.dev>
References: <112503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112503#issuecomment-778602321
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aaschmid sorry, I lost track of this PR :o Thanks for the reminder! Once this PRs target branch is updated to `staging` we can merge it. Ideally you'd rebase onto `git merge-base origin/master origin/staging` (avoids that CI requests reviews from unrelated maintainers), force-push, and change the target branch to `staging` via the UI. I can also take care of that if you want.

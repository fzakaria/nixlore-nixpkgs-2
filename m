From: "allusive-dev" <allusive-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] picom-allusive: init for 0.3.1
Date: Sun, 01 Oct 2023 08:01:14 +0000
Message-ID: <257979.c1741996840@nixpkgs.nixlore.dev>
In-Reply-To: <257979@nixpkgs.nixlore.dev>
References: <257979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257979#issuecomment-1741996840
X-GitHub-Login: allusive-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `git reset --soft HEAD~4`. Then, I unstaged the files with `git restore --staged .`, and first added `git add maintainers/maintainer-list.nix `, then commited that as `git commit -m "maintainers: add allusive"`, then I added the rest of it `git add .`, then commited that as `git commit -m "picom-allusive: init for 0.3.1"`. Finally, I would `git push --force`, but beware that is a potentially destructive operation.

Done!
Thanks so much for that @cafkafk!

From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unigine-heaven: init at 4.0
Date: Wed, 23 Feb 2022 00:27:45 +0000
Message-ID: <161221.c1048340203@nixpkgs.nixlore.dev>
In-Reply-To: <161221@nixpkgs.nixlore.dev>
References: <161221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161221#issuecomment-1048340203
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you can, please squash your commits into a single commit. Even better if you can move the change to the maintainers file into a separate commit. If you don't know how, it's a good idea to learn how to use `git rebase -i`. After rebasing you can use `git push --force-with-lease` to overwrite the commits you have pushed previously.

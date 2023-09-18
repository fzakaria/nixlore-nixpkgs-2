From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] tutanota-desktop: 3.112.6 -> 3.118.7
Date: Mon, 18 Sep 2023 17:30:47 +0000
Message-ID: <255888.c1724055239@nixpkgs.nixlore.dev>
In-Reply-To: <255888@nixpkgs.nixlore.dev>
References: <255888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255888#issuecomment-1724055239
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message here is wrong, since 23.05 was still on 3.112.6. Which means it's also not really a cherry-pick anymore at this point :)

Could you fix:
- The commit title, to use the right version.
- The commit message, to remove the fact that it's a cherry-pick (maybe do still reference the `master` commit?)
- The PR title just for future reference's sake (also to use the right version)

Thanks!

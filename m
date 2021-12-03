From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.21.2 -> 3.22.1
Date: Fri, 03 Dec 2021 22:49:29 +0000
Message-ID: <147818.c985893802@nixpkgs.nixlore.dev>
In-Reply-To: <147818@nixpkgs.nixlore.dev>
References: <147818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147818#issuecomment-985893802
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How exactly should I commit the updated patch? i.e. do I use the output of git diff, or git format-patch (as the original author did)? Only issue with the latter is that I guess I'd change the author info to the original author? Not sure.

Do you have permissions to push to this branch? (Don't know how one would do that in GitHub).

Feel free to attach `git format-patch` commit against `nixpkgs` and I'll apply it with `git am` as is for this branch.

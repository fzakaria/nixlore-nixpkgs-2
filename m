From: "nickfraser" <nickfraser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poly2tri-c: updated github repo source location to another mirror
Date: Mon, 25 Jan 2021 12:05:20 +0000
Message-ID: <109812.c766770269@nixpkgs.nixlore.dev>
In-Reply-To: <109812@nixpkgs.nixlore.dev>
References: <109812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109812#issuecomment-766770269
X-GitHub-Login: nickfraser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The author being hacked and having a PR with malicious code submitted (no offense nickfraser, its just for the sake of the argument) are very different thread models. We can't do anything about the first one.

No offense taken.

> @SuperSandro2000 @nickfraser The way the sources were swapped here is problematic imo. The new GitHub repo isn't just a mirror, but a new upstream, which could author malicious releases in the future. There seems not to be any trust relationship between the original project and the new repo here.

That applied to the previous repository as well. My goal was to merely put this library back into a working state, with the hash the same to ensure the PR didn't introduce any new breaking changes. I agree with all the points made above.

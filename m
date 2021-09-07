From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Tue, 07 Sep 2021 11:49:38 +0000
Message-ID: <135477.c914236360@nixpkgs.nixlore.dev>
In-Reply-To: <135477@nixpkgs.nixlore.dev>
References: <135477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135477#issuecomment-914236360
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you working on this? Otherwise I would try to fix it.

I started a `git bisect` attempt yesterday that didn't work out very well since I had to `git bisect skip` *a lot of* revisions due to eval errors or unrelated build failures. Also, updating to 1.42.0rc2 didn't fix the problem either.

If you want to take over that'd be fairly nice since I don't have the time currently to *also* look into this :)

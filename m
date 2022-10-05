From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mediathekview: 13.8.0 -> 13.9.1
Date: Wed, 05 Oct 2022 04:03:54 +0000
Message-ID: <194125.c1267907618@nixpkgs.nixlore.dev>
In-Reply-To: <194125@nixpkgs.nixlore.dev>
References: <194125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194125#issuecomment-1267907618
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The applications works flawlessly. I do get some suppressed Java errors on startup though. Not sure if we want to look into them:

Thanks, I didn't see that libGL also has issues. For libnotify there is an open issue, but I haven't had time yet to look into it:

https://github.com/NixOS/nixpkgs/issues/152257

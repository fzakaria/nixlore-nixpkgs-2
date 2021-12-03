From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.21.2 -> 3.22.1
Date: Fri, 03 Dec 2021 02:20:34 +0000
Message-ID: <147818.c985159774@nixpkgs.nixlore.dev>
In-Reply-To: <147818@nixpkgs.nixlore.dev>
References: <147818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147818#issuecomment-985159774
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, what would be the best way to find that? Right now my first thought is to just find a commit before the automake bump and try it.

It's naive but I can't think of anything better off the top of my head. Maybe looking at the commit Hydra builds successfully before the time that it was committed is ideal? Not sure.

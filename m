From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: updating all-cabal-hashes do not invalidate callHackage
Date: Thu, 06 Oct 2022 13:53:02 +0000
Message-ID: <194753.c1270093023@nixpkgs.nixlore.dev>
In-Reply-To: <194753@nixpkgs.nixlore.dev>
References: <194753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194753#issuecomment-1270093023
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no strong opinion of the change itself (with a small inclination towards merge). It’s a trade-off which probably affects different users differently?

In any way, before this is merged all the comments and the names of the function need to be refactored because with your change the comment contradicts what the code is saying.

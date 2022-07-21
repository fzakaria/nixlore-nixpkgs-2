From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uqm: 0.7.0 -> 0.8.0
Date: Thu, 21 Jul 2022 08:49:10 +0000
Message-ID: <181810.c1191218677@nixpkgs.nixlore.dev>
In-Reply-To: <181810@nixpkgs.nixlore.dev>
References: <181810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181810#issuecomment-1191218677
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, thanks for the pull request.

Now that UQM *finally* has support for SDL2, I added a commit that switches to it. I've also tested this with 3DO videos and the remix packs and it works fine with a few different savegames.

@athas: Can you please test whether it works for you with SDL2 as well?

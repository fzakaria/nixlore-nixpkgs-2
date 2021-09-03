From: "sledgehammervampire" <sledgehammervampire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hotspot: add rust demangling support (merge with next hotspot release)
Date: Fri, 03 Sep 2021 08:28:17 +0000
Message-ID: <133655.c912359745@nixpkgs.nixlore.dev>
In-Reply-To: <133655@nixpkgs.nixlore.dev>
References: <133655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133655#issuecomment-912359745
X-GitHub-Login: sledgehammervampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is supposed to work on darwin, but I don't run macOS, so I can't test it. I'll restrict the platform to linux.

Edit: I see that you were confused by the force push. Is there some way of making it more clear that I force pushed? I don't really want to pollute the public commit history with works-in-progress.
Edit: I've restricted the platform to linux. I've also rebased on top of a more recent master. Is that the norm here?

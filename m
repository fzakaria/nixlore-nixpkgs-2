From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/parse.nix: mkSkeletonFromList: improve readability
Date: Sun, 04 Sep 2022 20:26:21 +0000
Message-ID: <180964.c1236409556@nixpkgs.nixlore.dev>
In-Reply-To: <180964@nixpkgs.nixlore.dev>
References: <180964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180964#issuecomment-1236409556
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann and @Ericson2314, have you had a chance to look at this yet?

There are a few PRs open (like #186484) which, if merged ahead of this one, will invalidate the proof that the behavior of `mkSystemFromString` is unchanged.

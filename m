From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.ninja-python: replace with a stub implementation
Date: Fri, 25 Aug 2023 15:34:53 +0000
Message-ID: <246963.c1693551763@nixpkgs.nixlore.dev>
In-Reply-To: <246963@nixpkgs.nixlore.dev>
References: <246963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246963#issuecomment-1693551763
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe python2 is broken by this PR; it lands on master via #248496, and I can get python2 to build on [its parent](https://github.com/NixOS/nixpkgs/commit/bceafd3a3ad0494c87922993a271606acabccf3d) but afterward, not anymore. Maybe it's time to give up python2 and mark it as broken...

It builds fine on both master and staging-next.

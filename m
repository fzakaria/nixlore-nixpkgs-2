From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefetch-yarn-deps: Fix handling of scoped packages
Date: Tue, 21 Nov 2023 20:59:01 +0000
Message-ID: <257337.c1821670085@nixpkgs.nixlore.dev>
In-Reply-To: <257337@nixpkgs.nixlore.dev>
References: <257337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257337#issuecomment-1821670085
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg eval
@ofborg build prefetch-yarn-deps prefetch-yarn-deps.tests 

Requesting a fresh eval and also fetcher test build, since this eval is a bit stale and because the commit message uses `fetch-yarn-deps` instead of `prefetch-yarn-deps`, ofborg doesn't build the tests

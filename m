From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefetch-yarn-deps: Fix handling of scoped packages
Date: Wed, 22 Nov 2023 09:16:09 +0000
Message-ID: <257337.c1822381943@nixpkgs.nixlore.dev>
In-Reply-To: <257337@nixpkgs.nixlore.dev>
References: <257337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257337#issuecomment-1822381943
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg eval
@ofborg build prefetch-yarn-deps prefetch-yarn-deps.tests

> [...] because the commit message uses `fetch-yarn-deps` instead of `prefetch-yarn-deps`, ofborg doesn't build the tests

Fixed.

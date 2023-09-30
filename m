From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: 12.5.5 -> 12.5.6
Date: Sat, 30 Sep 2023 01:46:19 +0000
Message-ID: <258116.c1741623436@nixpkgs.nixlore.dev>
In-Reply-To: <258116@nixpkgs.nixlore.dev>
References: <258116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258116#issuecomment-1741623436
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@panicgh Btw, I've just noticed that Mullvad Browser 12.5.6 is also already available on torproject.org: 
https://dist.torproject.org/mullvadbrowser/
https://archive.torproject.org/tor-package-archive/mullvadbrowser/12.5.6/

I've added those & some other mirrors to the list of urls in #256935.

If they keep publishing Tor Browser & Mullvad Browser releases on those pages simultaneously, we could even update them in a single PR in the future.

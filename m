From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 12.1.1 is broken
Date: Sun, 30 Aug 2020 01:45:30 +0000
Message-ID: <96490.c683365008@nixpkgs.nixlore.dev>
In-Reply-To: <96490@nixpkgs.nixlore.dev>
References: <96490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96490#issuecomment-683365008
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, Mathematica still crashes with the same error.

I think you would need to also remove the libQt* libraries from the original distribution.

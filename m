From: "maisem" <maisem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.26.1 -> 1.26.2
Date: Wed, 06 Jul 2022 17:36:22 +0000
Message-ID: <180364.c1176499125@nixpkgs.nixlore.dev>
In-Reply-To: <180364@nixpkgs.nixlore.dev>
References: <180364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180364#issuecomment-1176499125
X-GitHub-Login: maisem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please fix: `error: undefined variable 'getent'`. Affecting `shadow` too?
> 
> @twitchyliquid64 How was your test of this package? Please, test again. (specially after fix)

I had missed a line during merge, fixed now.

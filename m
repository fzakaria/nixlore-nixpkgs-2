From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS removed?
Date: Mon, 19 Jul 2021 09:02:06 +0000
Message-ID: <130584.c882376910@nixpkgs.nixlore.dev>
In-Reply-To: <130584@nixpkgs.nixlore.dev>
References: <130584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130584#issuecomment-882376910
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed `ghcjs` because it was broken and had been broken for several months at that point. Reverting that commit won't accomplish anything, I'm afraid. Making `ghcjs` work again is going to be a more complicated task than that.

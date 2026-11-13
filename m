From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: clean up formatting
Date: Fri, 13 Nov 2026 20:01:53 +0000
Message-ID: <154068.r5897238064@nixpkgs.nixlore.dev>
In-Reply-To: <154068@nixpkgs.nixlore.dev>
References: <154068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154068#pullrequestreview-5897238064
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have mixed feelings about this PR. Re-formatting the entire module makes git history harder to read, `git blame` becomes more difficult, yet it achieves no functional benefits. I would even argue that the readability isn't improved significantly -- the current formatting seems fine to me. I'm not going to say I don't want it. I am not going to say I do want it either though. Whatever some sort of majority of others feel should be done I'll support.

From: "dyercode" <dyercode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.50.0 -> 0.52.2
Date: Sun, 05 Feb 2023 22:56:54 +0000
Message-ID: <205521.c1418288115@nixpkgs.nixlore.dev>
In-Reply-To: <205521@nixpkgs.nixlore.dev>
References: <205521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205521#issuecomment-1418288115
X-GitHub-Login: dyercode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Firstly @dyercode, please accept my apology for not seeing the request for review for this until now. I found it as I was working on a PR to bring to 0.53.0 since 0.50.0 now won't compile due to dn.h (DECNet).
>
> Another issue has emerged via #213185 where the build additionally fails as it is unable to locate libstdc++.a using clang++.
>
> In other words, we can't do any updates to ponyc until that PR hits master.
>
> When that happens, I'm happy to send you all the changes I made to 0.53.0 so you can raise a new PR, or… I can just push it when the time comes.
>
> Regardless, please consider adding yourself to the maintainers :-) <3

No worries. Was just something I was fiddling with for advent of code and seemed easy enough to contribute to save myself some recovers. LMK if you need me to do anything to this.

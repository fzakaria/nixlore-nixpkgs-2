From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fragments: 2.0.2 -> 2.1, mark as broken
Date: Sat, 04 Mar 2023 14:52:06 +0000
Message-ID: <218310.c1454764280@nixpkgs.nixlore.dev>
In-Reply-To: <218310@nixpkgs.nixlore.dev>
References: <218310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218310#issuecomment-1454764280
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As fragments starts in 22.11 but not from `master` or any of the unstable branches, there has to have been a regression in nixpkgs. I am currently trying to bisect, though have to skip a lot of commits due to mass rebuilds being necessary, which I can't afford on my good old 4th gen i5…

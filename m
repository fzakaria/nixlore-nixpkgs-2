From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prefetch-npm-deps: fix hash stability
Date: Thu, 24 Nov 2022 02:12:47 +0000
Message-ID: <202599.c1325859748@nixpkgs.nixlore.dev>
In-Reply-To: <202599@nixpkgs.nixlore.dev>
References: <202599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202599#issuecomment-1325859748
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I made sure that `prefetch-npm-deps` before this change and after this change produced the same hash (unless I did something wrong), which is why I ordered it like that. Does that sound sane, or should I move it?

Oh yeah it probably did if it didn't have hosted deps

I'm good with this now

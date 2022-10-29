From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.perf: fix cross-compilation by providing HOSTLD
Date: Sat, 29 Oct 2022 17:06:36 +0000
Message-ID: <197697.c1295904164@nixpkgs.nixlore.dev>
In-Reply-To: <197697@nixpkgs.nixlore.dev>
References: <197697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197697#issuecomment-1295904164
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi since you're the only one who's had a look at this so far, any thought on staging vs. master? It's the only open question that's really remaining here.

If you think it's fine on master I'll just merge this since I don't think we have an active maintainer for `perf` anymore (looking at viric's github activity).

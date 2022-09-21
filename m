From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.cctz: fix build
Date: Wed, 21 Sep 2022 21:00:32 +0000
Message-ID: <180325.c1254222855@nixpkgs.nixlore.dev>
In-Reply-To: <180325@nixpkgs.nixlore.dev>
References: <180325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180325#issuecomment-1254222855
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally commit should have been: `pkgsStatic.cctz: fix build`

CI should build as static. See:
https://github.com/NixOS/ofborg/#automatic-building

But I have no objection in merging this as it is.

I have opened an issue here to clarify this:
https://github.com/NixOS/ofborg/pull/613

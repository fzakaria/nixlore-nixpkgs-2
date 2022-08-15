From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.perfplot: Unbreak package
Date: Mon, 15 Aug 2022 23:34:12 +0000
Message-ID: <186765.c1215984268@nixpkgs.nixlore.dev>
In-Reply-To: <186765@nixpkgs.nixlore.dev>
References: <186765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186765#issuecomment-1215984268
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle I could consider patching out the two proprietary modules. The other module additions would be good to enable more tests and might be useful for future contributions too.
I would like to ubreak perfplot since it is still an active maintained and popular project. It just needs an additional dependency :)

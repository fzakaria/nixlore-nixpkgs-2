From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Mon, 06 Sep 2021 00:21:53 +0000
Message-ID: <135477.c913255250@nixpkgs.nixlore.dev>
In-Reply-To: <135477@nixpkgs.nixlore.dev>
References: <135477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135477#issuecomment-913255250
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > python pandas failure can be fixed by bumping to 1.3.2, needs [pandas-dev/pandas#36131](https://github.com/pandas-dev/pandas/pull/36131) and other bugfixes
> 
> Already in staging with alot of other python bumps.

And for those who didn't follow the discussion on matrix: Merged a rebased version of python-unstable to fix (among other things) pandas.

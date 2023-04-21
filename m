From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pip: 23.0.1 -> 23.1
Date: Fri, 21 Apr 2023 00:54:38 +0000
Message-ID: <227367.c1517107189@nixpkgs.nixlore.dev>
In-Reply-To: <227367@nixpkgs.nixlore.dev>
References: <227367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227367#issuecomment-1517107189
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since `pip` updates cause 5000+ rebuilds, you must send the PR to `staging` instead of the `master` branch.

I just opened #227373 against staging. Oddly, it looks like it is failing to build but it worked for me locally.

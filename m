From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] rizin: add patches for multiple CVEs
Date: Sat, 17 Sep 2022 20:13:18 +0000
Message-ID: <191689.c1250134074@nixpkgs.nixlore.dev>
In-Reply-To: <191689@nixpkgs.nixlore.dev>
References: <191689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191689#issuecomment-1250134074
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not if people are expecting stability from the stable branch. The CVEs literally point out the patches for you and mention that possibility.

Oh, that's another point I forgot to mention - the commit ids used here won't match the ones listed in the CVEs because I went and found the copies of those commits that made it into upstream's 0.4.1. The ones listed in the CVEs were either in their `dev` branch or even not a part of any branch. The commit contents are (near) identical.

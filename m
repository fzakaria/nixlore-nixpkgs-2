From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dask: fix sandboxed builds
Date: Sat, 24 Apr 2021 01:30:25 +0000
Message-ID: <120310.c826013128@nixpkgs.nixlore.dev>
In-Reply-To: <120310@nixpkgs.nixlore.dev>
References: <120310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120310#issuecomment-826013128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One question: can github possibly garbage collect a patch if the upstream PR uses a merge strategy that modifies the history (e.g. rebase or squash)?

It shouldn't https://github.community/t/does-github-ever-purge-commits-or-files-that-were-visible-at-some-time/1944/2.

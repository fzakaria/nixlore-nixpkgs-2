From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfortivpn: 1.20.2 -> 1.20.3
Date: Wed, 10 May 2023 05:26:25 +0000
Message-ID: <230687.c1541371794@nixpkgs.nixlore.dev>
In-Reply-To: <230687@nixpkgs.nixlore.dev>
References: <230687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230687#issuecomment-1541371794
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR solves exactly that issue (specifically the change to `ppp').

You will need to cherry-pick the commit as the PR hasn’t made it to unstable yet: <https://nixpk.gs/pr-tracker.html?pr=230687>

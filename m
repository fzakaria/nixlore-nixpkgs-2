From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.kirigami-addons: 0.8.0 -> 0.9.0
Date: Tue, 08 Aug 2023 20:46:20 +0000
Message-ID: <243495.r1568168569@nixpkgs.nixlore.dev>
In-Reply-To: <243495@nixpkgs.nixlore.dev>
References: <243495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243495#pullrequestreview-1568168569
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-build -A libsForQt5.kirigami-addons https://github.com/r-ryantm/nixpkgs/archive/bb26a6708688722026da296038bd1e2193e77515.tar.gz`

worked for me.

I also test-build these:

* tokodon
* spacebar
* neochat
* kalendar

from this PR.

Reviewed-by: matthiasbeyer <matthiasbeyer@users.noreply.github.com>

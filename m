From: "gbpdt" <gbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apache-airflow: 2.5.1 -> 2.6.0, remove from python3Packages
Date: Mon, 05 Jun 2023 07:49:09 +0000
Message-ID: <235081.r1461866271@nixpkgs.nixlore.dev>
In-Reply-To: <235081@nixpkgs.nixlore.dev>
References: <235081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235081#pullrequestreview-1461866271
X-GitHub-Login: gbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Did some basic testing which worked successfully, just some small comments on wording.

It's a shame we can't find a path to keep this in python3Packages, but agreed it is difficult to maintain with upstream consistently lagging behind on dependency upgrades. Better to have something working than nothing!

Reviewed-by: gbpdt <gbpdt@users.noreply.github.com>

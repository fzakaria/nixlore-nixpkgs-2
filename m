From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.warpinator: 1.2.14 -> 21
Date: Mon, 12 Sep 2022 13:45:27 +0000
Message-ID: <190934.c1243767681@nixpkgs.nixlore.dev>
In-Reply-To: <190934@nixpkgs.nixlore.dev>
References: <190934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190934#issuecomment-1243767681
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Too old checkout and does not contain https://github.com/NixOS/nixpkgs/pull/190264 :-/

Ah the [staging-next → staging](https://github.com/NixOS/nixpkgs/actions/workflows/periodic-merge-6h.yml) periodic merge CI is not working for a few days due to conflicts, so that's the reason since r-ryantm uses a common merge base of master and staging.

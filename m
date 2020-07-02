From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.transformers: 2.2.1 -> 3.0.1
Date: Thu, 02 Jul 2020 20:49:14 +0000
Message-ID: <91915.r442009930@nixpkgs.nixlore.dev>
In-Reply-To: <91915@nixpkgs.nixlore.dev>
References: <91915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91915#pullrequestreview-442009930
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM
* [x] Commits LGTM, minus subjective style of adding maintainer in separate commit
* [x] Builds clean via nix-review
* [x] tested via pytest & trivially w/ transformer-cli (same issue with python37Packages.transformers-cli as before, maybe re-test with that command & python37Packges.transformers in your test, vs python3Packages.transformers).

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>

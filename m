From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkdeveloptool-pine64: init at unstable-2021-09-04
Date: Sun, 22 May 2022 18:29:12 +0000
Message-ID: <173997.r981004641@nixpkgs.nixlore.dev>
In-Reply-To: <173997@nixpkgs.nixlore.dev>
References: <173997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173997#pullrequestreview-981004641
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As a general rule, I don't really like the concept of adding vendor-specific forks of *anything*, but here it's a bit different as the upstream (but still community) fork is *differently featured*.

AFAIUI the pine64-org (actually community thereof) fork is not just a dump from a vendor BSP or similar, but also is a cleanup of the vendor implementation, in addition to quality-of-life changes.

So in all, it's also a feature fork, not just a compatibility fork.

Reviewed-by: samueldr <samueldr@users.noreply.github.com>

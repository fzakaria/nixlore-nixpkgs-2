From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Cimg lockstep
Date: Thu, 04 May 2023 00:13:36 +0000
Message-ID: <228986.r1412068973@nixpkgs.nixlore.dev>
In-Reply-To: <228986@nixpkgs.nixlore.dev>
References: <228986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228986#pullrequestreview-1412068973
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The diff still looks good and it looks like everything still works in testing

I went ahead and confirmed cosmetic changes were in fact cosmetic and did not result in a meaningfully different derivation (other than ordering or noticeable changes like `sourceRoot` -> `preConfigure`)

Thank you again @AndersonTorres!

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>

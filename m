From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sage: 9.8 -> 10.0
Date: Mon, 22 May 2023 10:44:37 +0000
Message-ID: <218014.r1436341167@nixpkgs.nixlore.dev>
In-Reply-To: <218014@nixpkgs.nixlore.dev>
References: <218014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218014#pullrequestreview-1436341167
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This contains an update to the latest upstream release, with massive reduction of downstream changes. I found no new issues here while skimming patches, but waiting for additional reviews by someone else for few days may be good.

By the way, I missed the current development status on 23.05. If ZHF is ongoing, we would land this PR on unstable after we finished 23.05 and backport it then to avoid mess?

Reviewed-by: omasanori <omasanori@users.noreply.github.com>

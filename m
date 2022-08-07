From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] exim: 4.95 -> 4.96
Date: Sun, 07 Aug 2022 09:15:20 +0000
Message-ID: <185487.r1064393526@nixpkgs.nixlore.dev>
In-Reply-To: <185487@nixpkgs.nixlore.dev>
References: <185487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185487#pullrequestreview-1064393526
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

AFAIC, security is more important than backwards compatibility. Alternatively we would have to try cherry-picking only the relevant patches, but whether that's feasible or worth the effort I'm not sure.

Reviewed-by: 4z3 <4z3@users.noreply.github.com>

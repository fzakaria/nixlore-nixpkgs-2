From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miniaudio: unstable-2020-04-20 -> 0.11.11
Date: Sun, 13 Nov 2022 13:39:03 +0000
Message-ID: <200924.r1178243104@nixpkgs.nixlore.dev>
In-Reply-To: <200924@nixpkgs.nixlore.dev>
References: <200924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200924#pullrequestreview-1178243104
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tauon works fine with this applied, LGTM.

Would be nice if we could unify these two packages a bit but that would probably get a bit too hairy to be worth it.

Also a shame that miniaudio upstream does not tag their releases in git. Could be nice to have a comment mentioning that for people who look at the derivation for whatever reason and only see a raw commit hash.

Reviewed-by: jansol <jansol@users.noreply.github.com>

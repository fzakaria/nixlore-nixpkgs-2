From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgit,cgit-pink: enableParallelBuilding
Date: Wed, 18 May 2022 11:54:35 +0000
Message-ID: <173481.r976822185@nixpkgs.nixlore.dev>
In-Reply-To: <173481@nixpkgs.nixlore.dev>
References: <173481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173481#pullrequestreview-976822185
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Indeed, we've been also deploying cgit with `enableParallelBuilding = true` successfully for a year now, can't remember any race condition related build failures.

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>

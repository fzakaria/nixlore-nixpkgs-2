From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Linux bump default LLVM to 11
Date: Thu, 27 Jan 2022 14:17:21 +0000
Message-ID: <142593.r864930933@nixpkgs.nixlore.dev>
In-Reply-To: <142593@nixpkgs.nixlore.dev>
References: <142593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142593#pullrequestreview-864930933
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Haven't checked if relying on the default version in all cases is wise (depends on the package), but probably doesn't matter in the grand scheme of things (every default LLVM update will need careful checking for regressions).

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>

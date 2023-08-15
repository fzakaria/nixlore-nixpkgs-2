From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/meta.nix: introduce getExe'
Date: Tue, 15 Aug 2023 11:40:03 +0000
Message-ID: <248895.r1578389419@nixpkgs.nixlore.dev>
In-Reply-To: <248895@nixpkgs.nixlore.dev>
References: <248895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248895#pullrequestreview-1578389419
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is nice.

I've considered flipping the arguments, similar to `findFirst`, but I think it's more natural to preserve the order that's in the returned path, as @Scrumplex has already chosen to do.

Reviewed-by: roberth <roberth@users.noreply.github.com>

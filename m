From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netcoredbg: 2.0.0-895 -> 2.2.0-961
Date: Mon, 06 Mar 2023 19:48:14 +0000
Message-ID: <217815.r1327086920@nixpkgs.nixlore.dev>
In-Reply-To: <217815@nixpkgs.nixlore.dev>
References: <217815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217815#pullrequestreview-1327086920
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM :)

If you want to add yourself as a maintainer, you just change and commit (best as a separate commit in this PR) `maintainers/maintainer-list.nix` and then the `maintainer` field of this package.

As far as I know, we don't really have any official "becoming a maintainer process". Adding yourself to that field will cause ofborg to notify you of future PRs to this packages, and your email will be visible as maintainer in search.nixos.org.

Also if your PR won't get merged for a while, you can try posting it to https://discourse.nixos.org/t/prs-ready-for-review/3032 (and try to review other PRs posted there in exchange ;) )

Reviewed-by: mdarocha <mdarocha@users.noreply.github.com>

From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Add note about how to commit new maintainers-list.nix entry
Date: Tue, 08 Aug 2023 20:43:56 +0000
Message-ID: <248013.r1568163547@nixpkgs.nixlore.dev>
In-Reply-To: <248013@nixpkgs.nixlore.dev>
References: <248013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248013#pullrequestreview-1568163547
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, beat me to it.

Two remarks:

1. `<your github handle>`: just `handle` I think, see [this remark](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix#L21) - it doesn't have to be a GitHub username (not all GH names are valid attribute anyway, I think?)

2. Related: I wonder whether it should be explicit about submitting it as a separate commit. I think it makes sense and I see many reviewers request this, but on the other hand most committers/the GitHub default end up creating a merge commit, thus hiding said commit?

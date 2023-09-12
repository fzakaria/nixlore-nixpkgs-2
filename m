From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level: Add a warning on deprecated aliases
Date: Tue, 12 Sep 2023 19:55:57 +0000
Message-ID: <254752.c1716335503@nixpkgs.nixlore.dev>
In-Reply-To: <254752@nixpkgs.nixlore.dev>
References: <254752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254752#issuecomment-1716335503
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure where the PRs are, but it has definitely been tried before, may not have even been a PR but a comment.

Here's one commit https://github.com/nixos/nixpkgs/commit/5cd6c650545dbfe1d040bfbd00ad7ecc2f4f4763

The CI for this PR would likely fail even after adding a `name` fallback to the `pname`

From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [backport 210848] tagparser: 11.5.0 -> 11.5.1
Date: Mon, 16 Jan 2023 05:49:24 +0000
Message-ID: <210849.c1383523648@nixpkgs.nixlore.dev>
In-Reply-To: <210849@nixpkgs.nixlore.dev>
References: <210849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210849#issuecomment-1383523648
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If both PRs are made at the same time it's easy to break the cherry-pick ref if the master PR is rebased in the meantime. +1 for cherry-picking from master instead of a PR.

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.ansible-core: 2.13.1 -> 2.13.2
Date: Sun, 31 Jul 2022 01:03:18 +0000
Message-ID: <183970.r1056504917@nixpkgs.nixlore.dev>
In-Reply-To: <183970@nixpkgs.nixlore.dev>
References: <183970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183970#pullrequestreview-1056504917
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 183970 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  4 packages failed to build:

- python310Packages.ansible-kernel
- python310Packages.ansible-runner
- python39Packages.ansible-kernel
- python39Packages.ansible-runner    8 packages built:

- ansible-later (python310Packages.ansible-later)
- ansible-lint (python310Packages.ansible-lint)
- ansible_2_13 (python310Packages.ansible-core)
- python310Packages.ansible-compat
- python39Packages.ansible-compat
- python39Packages.ansible-core
- python39Packages.ansible-later
- python39Packages.ansible-lint

Reviewed-by: jonringer <jonringer@users.noreply.github.com>

From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] primesieve: 7.7 -> 7.8
Date: Tue, 15 Feb 2022 20:26:25 +0000
Message-ID: <159694.r883609976@nixpkgs.nixlore.dev>
In-Reply-To: <159694@nixpkgs.nixlore.dev>
References: <159694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159694#pullrequestreview-883609976
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 159694` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sageWithDoc

  6 packages built:

- haskellPackages.primesieve
- primecount
- primesieve
- python310Packages.primecountpy
- python39Packages.primecountpy
- sage

sageWithDoc is already failing on Hydra

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>

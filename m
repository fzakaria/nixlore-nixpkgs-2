From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stgit: 0.23 -> 1.0
Date: Mon, 22 Mar 2021 00:42:44 +0000
Message-ID: <112533.c803693608@nixpkgs.nixlore.dev>
In-Reply-To: <112533@nixpkgs.nixlore.dev>
References: <112533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112533#issuecomment-803693608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112533` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- stgit

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

stgit:

warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yamllint: enable tests
Date: Wed, 10 Mar 2021 10:35:30 +0000
Message-ID: <115730.c795221364@nixpkgs.nixlore.dev>
In-Reply-To: <115730@nixpkgs.nixlore.dev>
References: <115730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115730#issuecomment-795221364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115730` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

6 packages built:

- python38Packages.junos-eznc
- python38Packages.ntc-templates
- yamllint (python38Packages.yamllint)
- python39Packages.junos-eznc
- python39Packages.ntc-templates
- python39Packages.yamllint

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python38Packages.junos-eznc:

warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.520s’
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

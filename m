From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages: don't depend on contextlib2
Date: Sun, 05 Feb 2023 08:12:42 +0000
Message-ID: <214700.c1417074957@nixpkgs.nixlore.dev>
In-Reply-To: <214700@nixpkgs.nixlore.dev>
References: <214700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214700#issuecomment-1417074957
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 214700` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- checkov
- emborg (python310Packages.emborg)
- python311Packages.emborg
- python311Packages.quantiphy

  20 packages built:

- borgbackup
- internetarchive (python310Packages.internetarchive)
- python310Packages.cloudsplaining
- python310Packages.django_silk
- python310Packages.duecredit
- python310Packages.llfuse
- python310Packages.parametrize-from-file
- python310Packages.policy-sentry
- python310Packages.quantiphy
- python310Packages.schema
- python310Packages.tubeup
- python311Packages.cloudsplaining
- python311Packages.django_silk
- python311Packages.duecredit
- python311Packages.internetarchive
- python311Packages.llfuse
- python311Packages.parametrize-from-file
- python311Packages.policy-sentry
- python311Packages.schema
- python311Packages.tubeup

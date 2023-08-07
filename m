From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/no-x-libs:_use_pythonPackagesExtensions_t?= =?utf-8?q?o_construct_python_ove=E2=80=A6?=
Date: Mon, 07 Aug 2023 14:56:06 +0000
Message-ID: <241565.r1565538600@nixpkgs.nixlore.dev>
In-Reply-To: <241565@nixpkgs.nixlore.dev>
References: <241565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241565#pullrequestreview-1565538600
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This evals fine and the derivation hash when evaluating with the no-x overlay for `python3Packages.matplotlib` is the same before and after this change, so there should be no regression. I'll go ahead and merge

Thank you!

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>

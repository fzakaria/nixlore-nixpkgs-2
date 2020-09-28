From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: Fix bazel query and provide a default java toolchain
Date: Mon, 28 Sep 2020 12:00:14 +0000
Message-ID: <98611.c699962554@nixpkgs.nixlore.dev>
In-Reply-To: <98611@nixpkgs.nixlore.dev>
References: <98611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98611#issuecomment-699962554
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be related to https://github.com/tweag/rules_haskell/issues/1414? In my quick testing, this PR's bazel didn't fix that issue, so maybe not.

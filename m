From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Partially_revert_"haskellPackages.mkDerivation:?= =?utf-8?q?_propagate_pc_deps_for=E2=80=A6?=
Date: Tue, 31 Oct 2023 04:17:16 +0000
Message-ID: <260907.c1786414773@nixpkgs.nixlore.dev>
In-Reply-To: <260907@nixpkgs.nixlore.dev>
References: <260907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260907#issuecomment-1786414773
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@locallycompact were you able to figure out why the pc dep propagation feature isn't working for you automatically?

Also, are you interested in sending a PR with the workaround fix you figured out?  (If so, could you target the `haskell-updates` branch instead of `master`?)

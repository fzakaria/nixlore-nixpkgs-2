From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.camlp5:_7.14_=E2=86=92_8.00.05?=
Date: Fri, 04 Aug 2023 21:51:56 +0000
Message-ID: <247144.c1666214638@nixpkgs.nixlore.dev>
In-Reply-To: <247144@nixpkgs.nixlore.dev>
References: <247144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247144#issuecomment-1666214638
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The edge case seems to be `ledit` on aarch64-darwin, which works before the downgrade to OCaml 4.11? The other packages should work anyway.

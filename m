From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.bitstring:_4.0.1_=E2=86=92_4.1.0?=
Date: Fri, 19 Mar 2021 10:43:55 +0000
Message-ID: <116345.c802731862@nixpkgs.nixlore.dev>
In-Reply-To: <116345@nixpkgs.nixlore.dev>
References: <116345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116345#issuecomment-802731862
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t understand: `ppx_bitstring` works well with OCaml 4.07.

Sorry, I misread the upstream `opam` file, OCaml 4.08 is only required for the test suite.

From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql-cohttp: `ocaml-crunch` -> `crunch`
Date: Thu, 28 Apr 2022 05:55:43 +0000
Message-ID: <170664.c1111777162@nixpkgs.nixlore.dev>
In-Reply-To: <170664@nixpkgs.nixlore.dev>
References: <170664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170664#issuecomment-1111777162
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I should have phrased it better. `ocaml-crunch` is compiled by an OCaml compiler which needs to be built / downloaded in addition to the compiler one might be using, if not the same as `ocamlPackages.ocaml.version`.

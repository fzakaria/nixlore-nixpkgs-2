From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql-cohttp: `ocaml-crunch` -> `crunch`
Date: Thu, 28 Apr 2022 05:41:09 +0000
Message-ID: <170664.c1111769934@nixpkgs.nixlore.dev>
In-Reply-To: <170664@nixpkgs.nixlore.dev>
References: <170664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170664#issuecomment-1111769934
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a project that depends on `ocamlPackages_4_x.graphql-cohttp` where `x` is different than `ocamlPackages.ocaml.version` I want to avoid bringing in 2 OCaml compilers.

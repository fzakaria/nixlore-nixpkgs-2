From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.findlib: 1.8.1 -> 1.9.1
Date: Mon, 22 Mar 2021 20:56:25 +0000
Message-ID: <116770.c804388744@nixpkgs.nixlore.dev>
In-Reply-To: <116770@nixpkgs.nixlore.dev>
References: <116770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116770#issuecomment-804388744
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also add this to the ocaml rebuilds in staging, basically everything OCaml depends on findlib. (Might even be slightly more rebuilds than the 4.10 compiler)

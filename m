From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.csexp: fix minimum OCaml version
Date: Thu, 01 Oct 2020 07:37:46 +0000
Message-ID: <98957.c701950754@nixpkgs.nixlore.dev>
In-Reply-To: <98957@nixpkgs.nixlore.dev>
References: <98957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98957#issuecomment-701950754
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is something wrong about `dune-configurator`: probably a missing `minumumOCamlVersion`.

From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.yaml: 3.0.0 -> 3.1.0
Date: Tue, 05 Jul 2022 05:08:12 +0000
Message-ID: <180139.c1174617785@nixpkgs.nixlore.dev>
In-Reply-To: <180139@nixpkgs.nixlore.dev>
References: <180139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180139#issuecomment-1174617785
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `yaml` requires OCaml ≥ 4.13. Please set `minimalOCamlVersion` accordingly.

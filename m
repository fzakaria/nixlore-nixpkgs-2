From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] ocamlPackages.ppxlib: 0.23.0 -> 0.24.0
Date: Sun, 23 Jan 2022 13:11:39 +0000
Message-ID: <154901.r860320928@nixpkgs.nixlore.dev>
In-Reply-To: <154901@nixpkgs.nixlore.dev>
References: <154901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154901#pullrequestreview-860320928
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `tezos-protocol-environment-sigs` requires OCaml ≥ 4.12; can you please set its `minimalOCamlVersion`? Thanks.

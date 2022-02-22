From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases.nix: convert or remove aliases older than 2019-06-01
Date: Tue, 22 Feb 2022 11:46:24 +0000
Message-ID: <161146.c1047714108@nixpkgs.nixlore.dev>
In-Reply-To: <161146@nixpkgs.nixlore.dev>
References: <161146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161146#issuecomment-1047714108
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, please do deprecate the OCaml aliases. All recent OCaml versions are only available through `ocaml-ng`, so there really is no reason that these aliases are kept.

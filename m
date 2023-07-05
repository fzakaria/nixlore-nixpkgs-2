From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocamlformat: Move into 'ocamlPackages'
Date: Wed, 05 Jul 2023 15:36:14 +0000
Message-ID: <241708.r1514817081@nixpkgs.nixlore.dev>
In-Reply-To: <241708@nixpkgs.nixlore.dev>
References: <241708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241708#pullrequestreview-1514817081
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you also need to change ocamlformat/generic.nix to not take `ocaml-ng` as an argument

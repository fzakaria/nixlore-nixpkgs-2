From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coqPackages.mathcomp: 1.13.0 -> 1.14.0
Date: Wed, 02 Feb 2022 07:56:15 +0000
Message-ID: <157033.r870182672@nixpkgs.nixlore.dev>
In-Reply-To: <157033@nixpkgs.nixlore.dev>
References: <157033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157033#pullrequestreview-870182672
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@vbgl ok modulo a build failure on darwin which is defintely not due to us, but which would require fixing:
`builder for '/nix/store/69ls90p7c7yigjvhv3zq9v445q2m7ka4-ocaml4.10.2-cairo2-0.6.2.drv' failed with exit code 1`
cf https://logs.nix.ci/?key=nixos/nixpkgs.157033&attempt_id=fac4be14-8607-45d6-b07d-06ea7c100017)

Please merge

Reviewed-by: CohenCyril <CohenCyril@users.noreply.github.com>

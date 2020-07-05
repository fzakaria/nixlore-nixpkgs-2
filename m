From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/common/acme/server/*: use X.509 v3 certificate
Date: Sun, 05 Jul 2020 16:49:14 +0000
Message-ID: <92322.c653911309@nixpkgs.nixlore.dev>
In-Reply-To: <92322@nixpkgs.nixlore.dev>
References: <92322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92322#issuecomment-653911309
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`codimd.nix` just hangs, `ec2.nix` and `google-oslogin/default.nix` fail with errors seemingly unrelated to the certificate change.

From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenLDAP: All SSL/TLS BINDs fail in nixos-unstable
Date: Mon, 06 Nov 2023 11:25:17 +0000
Message-ID: <258833.c1794607352@nixpkgs.nixlore.dev>
In-Reply-To: <258833@nixpkgs.nixlore.dev>
References: <258833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258833#issuecomment-1794607352
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another very interesting tidbit. Running the tests for `./nixos/tests/sssd-ldap.nix` which has some ldaps setup does seem to run fine in a VM.

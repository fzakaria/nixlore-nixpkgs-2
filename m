From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.36.0 -> 1.36.1
Date: Thu, 25 May 2023 08:32:29 +0000
Message-ID: <233930.c1562502954@nixpkgs.nixlore.dev>
In-Reply-To: <233930@nixpkgs.nixlore.dev>
References: <233930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233930#issuecomment-1562502954
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OfBorg build busybox pkgsStatic.busybox nixosTests.initrd-network-openvpn nixosTests.initrd-network-ssh nixosTests.initrd-luks-empty-passphrase nixosTests.initrd-luks-empty-passphrase nixosTests.initrdNetwork nixosTests.initrd-secrets nixosTests.initrd-secrets-changing nix nixStatic

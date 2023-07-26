From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.05] netbox: 3.5.3 -> 3.5.6
Date: Wed, 26 Jul 2023 06:55:56 +0000
Message-ID: <241635.c1651087374@nixpkgs.nixlore.dev>
In-Reply-To: <241635@nixpkgs.nixlore.dev>
References: <241635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241635#issuecomment-1651087374
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test `NIXPKGS_ALLOW_INSECURE=1 nix build -f nixpkgs nixosTests.netbox_3_3` pass locally.

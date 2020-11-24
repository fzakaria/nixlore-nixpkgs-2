From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timescaledb: Move unfree library to separate package to fix the license
Date: Tue, 24 Nov 2020 09:07:35 +0000
Message-ID: <103507.c732759487@nixpkgs.nixlore.dev>
In-Reply-To: <103507@nixpkgs.nixlore.dev>
References: <103507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103507#issuecomment-732759487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 103507` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  2 packages built:

- postgresqlPackages.timescaledb (postgresql11Packages.timescaledb)
- postgresqlPackages.timescaledb-tsl (postgresql11Packages.timescaledb-tsl)

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ConvertASN1: 0.27 -> 0.33
Date: Sat, 25 Sep 2021 09:48:22 +0000
Message-ID: <139401.c927096666@nixpkgs.nixlore.dev>
In-Reply-To: <139401@nixpkgs.nixlore.dev>
References: <139401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139401#issuecomment-927096666
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139401` at ccb5c228 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- openxpki <https://gist.github.com/6a4de56c1ad82336d3c5b42ce828b67c>

  22 packages built successfully:

- john
- lbdb
- perl532Packages.CatalystAuthenticationStoreLDAP
- perl532Packages.ConvertASN1
- perl532Packages.CryptPKCS10
- perl532Packages.CryptPerl
- perl532Packages.CryptX509
- perl532Packages.NetLDAP (perl532Packages.perlldap)
- perl532Packages.NetLDAPServer
- perl532Packages.NetLDAPServerTest
- perl534Packages.CatalystAuthenticationStoreLDAP
- perl534Packages.ConvertASN1
- perl534Packages.CryptPKCS10
- perl534Packages.CryptPerl
- perl534Packages.CryptX509
- perl534Packages.NetLDAP (perl534Packages.perlldap)
- perl534Packages.NetLDAPServer
- perl534Packages.NetLDAPServerTest
- rt
- shelldap
- smokeping
- sympa

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 139401` at ccb5c228 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- openxpki <https://gist.github.com/986bc733dbc3f2623a086356294b0607>

  22 packages built successfully:

- john
- lbdb
- perl532Packages.CatalystAuthenticationStoreLDAP
- perl532Packages.ConvertASN1
- perl532Packages.CryptPKCS10
- perl532Packages.CryptPerl
- perl532Packages.CryptX509
- perl532Packages.NetLDAP (perl532Packages.perlldap)
- perl532Packages.NetLDAPServer
- perl532Packages.NetLDAPServerTest
- perl534Packages.CatalystAuthenticationStoreLDAP
- perl534Packages.ConvertASN1
- perl534Packages.CryptPKCS10
- perl534Packages.CryptPerl
- perl534Packages.CryptX509
- perl534Packages.NetLDAP (perl534Packages.perlldap)
- perl534Packages.NetLDAPServer
- perl534Packages.NetLDAPServerTest
- rt
- shelldap
- smokeping
- sympa

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

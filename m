From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.11] libressl: 3.4.1 -> 3.4.3, libressl_3_2: add patch for CVE-2022-0778
Date: Mon, 21 Mar 2022 22:27:57 +0000
Message-ID: <164881.r916423971@nixpkgs.nixlore.dev>
In-Reply-To: <164881@nixpkgs.nixlore.dev>
References: <164881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164881#pullrequestreview-916423971
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 164881 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  1 package marked as broken and skipped:

- timedoctor    2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test    35 packages built:

- acme-client
- catgirl
- citra
- disnix
- disnixos
- dydisnix
- dysnomia
- foundationdb (foundationdb61)
- foundationdb51
- foundationdb52
- foundationdb60
- gmid
- libressl (libressl_3_4)
- libressl_3_2
- lispPackages.nyxt
- mydumper
- netcat
- notemap
- nyxt
- openntpd (openntpd_nixos)
- opensmtpd
- pounce
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- sacc
- telescope
- tests.trivial-builders.references
- twa
- wasm-pack

Reviewed-by: jonringer <jonringer@users.noreply.github.com>

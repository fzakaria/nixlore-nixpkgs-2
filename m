From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: remove weird and old man compression workaround
Date: Mon, 09 May 2022 05:00:33 +0000
Message-ID: <172102.c1120643466@nixpkgs.nixlore.dev>
In-Reply-To: <172102@nixpkgs.nixlore.dev>
References: <172102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172102#issuecomment-1120643466
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 172102` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- acme-sh
- testssl
- twa

  16 packages failed to build:

- cvsq
- gitolite
- hyprspace
- iodine
- libressl_3_5
- nettools
- openconnect
- openconnect_openssl
- openconnect_unstable
- swtpm
- unixtools.arp
- unixtools.ifconfig
- unixtools.netstat
- unixtools.ping
- unixtools.route
- vpnc-scripts

  13 packages built:

- catgirl
- disnix
- dydisnix
- dysnomia
- libressl
- netcat
- notemap
- openntpd (openntpd_nixos)
- perseus-cli
- restream
- sacc
- telescope
- wasm-pack

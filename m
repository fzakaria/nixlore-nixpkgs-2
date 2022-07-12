From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: fix build on aarch64-darwin
Date: Tue, 12 Jul 2022 14:46:30 +0000
Message-ID: <181239.c1181852681@nixpkgs.nixlore.dev>
In-Reply-To: <181239@nixpkgs.nixlore.dev>
References: <181239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181239#issuecomment-1181852681
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 181239` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- lispPackages.nyxt
- twa

  3 packages failed to build:

- geomyidae
- kamid
- tinystatus

  11 packages built:

- catgirl
- disnix
- dydisnix
- dysnomia
- libressl
- netcat
- notemap
- openntpd (openntpd_nixos)
- restream
- sacc
- telescope

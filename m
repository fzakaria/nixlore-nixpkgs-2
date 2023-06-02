From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [Backport release-23.05] treewide: unpin go
Date: Fri, 02 Jun 2023 10:00:35 +0000
Message-ID: <235550.c1573473820@nixpkgs.nixlore.dev>
In-Reply-To: <235550@nixpkgs.nixlore.dev>
References: <235550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235550#issuecomment-1573473820
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 235550` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- cloudflared

  20 packages built:

- browserpass
- dnsproxy
- erigon
- eris-go
- grafana-agent
- ipfs-cluster
- kubo
- kubo.systemd_unit
- kubo.systemd_unit_hardened
- open-policy-agent
- pcp
- prometheus-openldap-exporter
- protonmail-bridge
- python310Packages.ipwhl
- python310Packages.ipwhl.dist
- python311Packages.ipwhl
- python311Packages.ipwhl.dist
- sftpgo
- toxiproxy
- victoriametrics

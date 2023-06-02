From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: unpin go
Date: Fri, 02 Jun 2023 02:27:31 +0000
Message-ID: <235467.c1573048345@nixpkgs.nixlore.dev>
In-Reply-To: <235467@nixpkgs.nixlore.dev>
References: <235467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235467#issuecomment-1573048345
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 235467` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages built:

- browserpass
- cloudflared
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

I've dropped `kube-router`

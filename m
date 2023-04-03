From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network_cmds: unconditionally exclude Unbound
Date: Mon, 03 Apr 2023 01:49:06 +0000
Message-ID: <224423.c1493523015@nixpkgs.nixlore.dev>
In-Reply-To: <224423@nixpkgs.nixlore.dev>
References: <224423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224423#issuecomment-1493523015
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 224423` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- hyprspace
- isabelle
- isabelle-components.isabelle-linter
- swtpm
- swtpm.man
- tlaps

  19 packages built:

- acme-sh
- cvsq
- gitolite
- iodine
- nettools
- openconnect
- openconnect.dev
- openconnect_openssl
- openconnect_openssl.dev
- openconnect_unstable
- openconnect_unstable.dev
- testssl
- tinystatus
- unixtools.arp
- unixtools.ifconfig
- unixtools.netstat
- unixtools.ping
- unixtools.route
- vpnc-scripts

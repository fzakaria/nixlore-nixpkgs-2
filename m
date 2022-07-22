From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.network_cmds: fix build on aarch64-darwin
Date: Fri, 22 Jul 2022 08:16:20 +0000
Message-ID: <179971.c1192309005@nixpkgs.nixlore.dev>
In-Reply-To: <179971@nixpkgs.nixlore.dev>
References: <179971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179971#issuecomment-1192309005
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 179971` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- acme-sh
- openconnect_gnutls
- openconnect_head
- swtpm-tpm2
- testssl

  16 packages built:

- cvsq
- gitolite
- hyprspace
- iodine
- nettools
- openconnect
- openconnect_openssl
- openconnect_unstable
- swtpm
- tinystatus
- unixtools.arp
- unixtools.ifconfig
- unixtools.netstat
- unixtools.ping
- unixtools.route
- vpnc-scripts

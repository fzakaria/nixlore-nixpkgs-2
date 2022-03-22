From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnatpmp: fix dyld path on darwin
Date: Tue, 22 Mar 2022 16:29:51 +0000
Message-ID: <164241.c1075364325@nixpkgs.nixlore.dev>
In-Reply-To: <164241@nixpkgs.nixlore.dev>
References: <164241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164241#issuecomment-1075364325
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 164241` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- transmission-qt

  2 packages failed to build:

- libtransmission
- transmission

  2 packages built:

- libnatpmp
- transmission-gtk

From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.05] bpftrace/bpftool: libelf -> elfutils dependency update
Date: Sun, 21 Aug 2022 16:02:11 +0000
Message-ID: <187761.c1221573619@nixpkgs.nixlore.dev>
In-Reply-To: <187761@nixpkgs.nixlore.dev>
References: <187761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187761#issuecomment-1221573619
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without https://github.com/NixOS/nixpkgs/pull/181349, building `bpftools` fails on `nixos-22.05`.

From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: fix !enablePrivSep build, nixos/dhcpcd: assert if dhcpcd would crash
Date: Wed, 22 Dec 2021 21:02:09 +0000
Message-ID: <151795.c999878083@nixpkgs.nixlore.dev>
In-Reply-To: <151795@nixpkgs.nixlore.dev>
References: <151795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151795#issuecomment-999878083
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is that machine using a memory allocator that isn't `libc` or `scudo`?

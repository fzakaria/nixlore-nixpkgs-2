From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: stable supports up to Linux 6.4
Date: Thu, 27 Jul 2023 05:54:19 +0000
Message-ID: <245561.c1652954877@nixpkgs.nixlore.dev>
In-Reply-To: <245561@nixpkgs.nixlore.dev>
References: <245561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245561#issuecomment-1652954877
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that ZFS' META was recently updated to indicate Linux 6.4 compat:

https://github.com/openzfs/zfs/commit/fb344f5aeb7088238f9bd3c2a8507132b702cfed

Provided, this is their master, but I'd expect recent-ish releases (maybe 2.1.13 soon?) to include it.

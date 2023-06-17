From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] grub: backport patch to fix e2fsprogs 1.47 incompatibility
Date: Sat, 17 Jun 2023 15:52:53 +0000
Message-ID: <238288.c1595792837@nixpkgs.nixlore.dev>
In-Reply-To: <238288@nixpkgs.nixlore.dev>
References: <238288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238288#issuecomment-1595792837
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't have this e2fsprogs in NixOS 23.05, but other distros do, and this may cause FUN TIMES.

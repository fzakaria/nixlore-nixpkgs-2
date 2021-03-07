From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/anbox: use mainline drivers when available
Date: Sun, 07 Mar 2021 02:24:18 +0000
Message-ID: <102341.c792173609@nixpkgs.nixlore.dev>
In-Reply-To: <102341@nixpkgs.nixlore.dev>
References: <102341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102341#issuecomment-792173609
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I'll work on the kernel patches separately. I'm unable to build 5.10 or 5.11 with the module patches at this point anyways. zen kernel has also reverted the patches. https://github.com/zen-kernel/zen-kernel/commit/feb930b92396859a09ad5db7d0dbaba0fe34e496

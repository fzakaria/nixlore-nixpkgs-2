From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: fix build on pvgrub
Date: Sat, 16 Jul 2022 08:51:21 +0000
Message-ID: <181639.c1186123908@nixpkgs.nixlore.dev>
In-Reply-To: <181639@nixpkgs.nixlore.dev>
References: <181639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181639#issuecomment-1186123908
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grub1 test failing, but I cannot imagine it's related.

Makes sense to just disable it for xen, symphorien didn't mention xen specifically so I'd expect it to have no impact for their debugging.

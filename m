From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: introduce `virtualisation.directBoot`
Date: Fri, 26 May 2023 20:55:43 +0000
Message-ID: <234034.c1564940904@nixpkgs.nixlore.dev>
In-Reply-To: <234034@nixpkgs.nixlore.dev>
References: <234034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234034#issuecomment-1564940904
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is directBoot not a trivial `boot.loader` implementation? Shouldn't it be under `boot.loader` instead of `virtualisation`?
I'll happily accept a clear answer, and I think the answer would be worth documenting.

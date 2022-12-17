From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 7.1.0 -> 7.2.0
Date: Sat, 17 Dec 2022 19:31:34 +0000
Message-ID: <206163.c1356404596@nixpkgs.nixlore.dev>
In-Reply-To: <206163@nixpkgs.nixlore.dev>
References: <206163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206163#issuecomment-1356404596
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error message is awful. Can we check the kernel version before launching any vms on i686?

I think if we check the version, and upgrade hydra, we have a reasonably good story for i686.

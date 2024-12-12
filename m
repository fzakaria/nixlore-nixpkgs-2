From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-guest: Ensure virtiofs is available in initrd
Date: Thu, 12 Dec 2024 15:58:31 +0000
Message-ID: <237701.r2500093860@nixpkgs.nixlore.dev>
In-Reply-To: <237701@nixpkgs.nixlore.dev>
References: <237701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237701#pullrequestreview-2500093860
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get why want block device support, but if virtio-based filesystems are used, are kernel modules like this not automatically populated?

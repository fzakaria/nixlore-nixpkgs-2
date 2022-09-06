From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: ensure we do not overwrite the partition table when EFI is in use
Date: Tue, 06 Sep 2022 00:25:28 +0000
Message-ID: <189935.c1237543544@nixpkgs.nixlore.dev>
In-Reply-To: <189935@nixpkgs.nixlore.dev>
References: <189935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189935#issuecomment-1237543544
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test installer.simple
@ofborg test simple
@ofborg test non-default-filesystems
@ofborg test swap-partition

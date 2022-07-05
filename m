From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix build with Linux >=5.18
Date: Tue, 05 Jul 2022 17:51:43 +0000
Message-ID: <180263.c1175335471@nixpkgs.nixlore.dev>
In-Reply-To: <180263@nixpkgs.nixlore.dev>
References: <180263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180263#issuecomment-1175335471
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Important to note, ZFS is not alone, this was the fix in kernel-side: https://github.com/NixOS/nixpkgs/pull/175433

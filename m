From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: add patch to support ZFS zstd compression on root
Date: Mon, 31 Jul 2023 16:39:35 +0000
Message-ID: <246363.c1658747339@nixpkgs.nixlore.dev>
In-Reply-To: <246363@nixpkgs.nixlore.dev>
References: <246363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246363#issuecomment-1658747339
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, maybe it can be behind a flag, something like `enableOutOfTreeZFSZSTD` to indicate it could break or be unstable

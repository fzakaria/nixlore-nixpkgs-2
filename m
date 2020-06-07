From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 12.1.0 -> 12.1.1
Date: Sun, 07 Jun 2020 03:18:16 +0000
Message-ID: <89172.c640150652@nixpkgs.nixlore.dev>
In-Reply-To: <89172@nixpkgs.nixlore.dev>
References: <89172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89172#issuecomment-640150652
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It only happens when crosscompiling to aarch64 from x86_64 using binfmt/qemu-aarch64. Does not happen on native builds on aarch64. I don't have more information for now.

From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "oneDNN: 2.7.1 -> 3.0", fixes #207551
Date: Sun, 25 Dec 2022 15:07:20 +0000
Message-ID: <207673.c1364695809@nixpkgs.nixlore.dev>
In-Reply-To: <207673@nixpkgs.nixlore.dev>
References: <207673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207673#issuecomment-1364695809
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Before merging this, could you test if [24260ad](https://github.com/NixOS/nixpkgs/commit/24260ad53c9466a01e7985d29da3f0e3ecb84adf) fixes this without the revert? Also `MIGraphX` will be the second package and does build, so I'm not sure it's wise to revert this.

On it, testing it out :)

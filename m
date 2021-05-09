From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptodev: mark broken for kernels < 4.10 on aarch64
Date: Sun, 09 May 2021 01:57:37 +0000
Message-ID: <122281.c835625851@nixpkgs.nixlore.dev>
In-Reply-To: <122281@nixpkgs.nixlore.dev>
References: <122281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122281#issuecomment-835625851
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://hydra.nixos.org/eval/1668552?filter=cryptodev&compare=1668435&full=#tabs-still-fail, it looks like it these may work, it's just that those older kernels don't build.

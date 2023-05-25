From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: add option for named network interfaces
Date: Thu, 25 May 2023 10:04:23 +0000
Message-ID: <233350.c1562633516@nixpkgs.nixlore.dev>
In-Reply-To: <233350@nixpkgs.nixlore.dev>
References: <233350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233350#issuecomment-1562633516
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please review the 4 new failures here: https://hydra.nixos.org/eval/1795393

I think aarch64 are classical spurious failures, please double check the x86_64 one.

If we are good, I think this is good to go.

From: "td5038" <td5038@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS flake config won't build because of missing attribute
Date: Fri, 21 Jul 2023 03:03:44 +0000
Message-ID: <244556.c1644920394@nixpkgs.nixlore.dev>
In-Reply-To: <244556@nixpkgs.nixlore.dev>
References: <244556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244556#issuecomment-1644920394
X-GitHub-Login: td5038
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`boot.kernelPackages = inputs.chaotic.packages.x86_64-linux.linux_cachyos`
That's taken out of [my config](https://github.com/td5038/dotfiles-fubased)

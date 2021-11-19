From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nixos-generate-config: add networkmanager to template
Date: Fri, 19 Nov 2021 21:42:10 +0000
Message-ID: <146642.c974491385@nixpkgs.nixlore.dev>
In-Reply-To: <146642@nixpkgs.nixlore.dev>
References: <146642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146642#issuecomment-974491385
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/9c217dfadb74c21aa43f74c6c59881a9c173b5d4/nixos/modules/installer/tools/tools.nix#L33-L40

the usage of path is wrong so i'll fix that too and add `mkpasswd`

From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyopenssl fails to build on aarch64-darwin
Date: Sat, 02 Jul 2022 17:40:45 +0000
Message-ID: <175875.c1172934116@nixpkgs.nixlore.dev>
In-Reply-To: <175875@nixpkgs.nixlore.dev>
References: <175875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175875#issuecomment-1172934116
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this also affects qemu which is a very important package IMHO.

(Edit: Qemu, haskell-packages and other urllib-dependent packages are fixed on staging using a workaround.)

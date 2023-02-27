From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldb: copy cross fix from tevent
Date: Mon, 27 Feb 2023 15:51:48 +0000
Message-ID: <217341.c1446577658@nixpkgs.nixlore.dev>
In-Reply-To: <217341@nixpkgs.nixlore.dev>
References: <217341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217341#issuecomment-1446577658
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i fixed `pkgsCross.aarch64-multiplatform.ldb` in https://github.com/NixOS/nixpkgs/pull/215839

weird that it needs the fix from tevent on `pkgsCross.raspberryPi.ldb`

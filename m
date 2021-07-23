From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Backport Mesa 21.1.x to 21.05
Date: Fri, 23 Jul 2021 09:35:13 +0000
Message-ID: <130786.c885518836@nixpkgs.nixlore.dev>
In-Reply-To: <130786@nixpkgs.nixlore.dev>
References: <130786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130786#issuecomment-885518836
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably did get some testing: mesa-21.1.2 with llvm-11.1.0 [was](https://hydra.nixos.org/job/nixpkgs/trunk/mesa.x86_64-linux) on NixPkgs master for about nine days.  I didn't look into channel history, but I'm confident it was there for at least a few days, as we're managing to keep the channels quite fresh these weeks.

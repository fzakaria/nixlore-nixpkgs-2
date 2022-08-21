From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: assorted build cleanups
Date: Sun, 21 Aug 2022 07:59:34 +0000
Message-ID: <187252.c1221493504@nixpkgs.nixlore.dev>
In-Reply-To: <187252@nixpkgs.nixlore.dev>
References: <187252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187252#issuecomment-1221493504
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke build of some kernels, so I'd suggest prompt fix or reverting for now.  Example: https://hydra.nixos.org/build/188038089

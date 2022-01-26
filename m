From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport staging-next-21.11] libredirect: fix build for aarch64-darwin
Date: Wed, 26 Jan 2022 11:35:58 +0000
Message-ID: <156839.c1022116890@nixpkgs.nixlore.dev>
In-Reply-To: <156839@nixpkgs.nixlore.dev>
References: <156839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156839#issuecomment-1022116890
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem got backported, so we now need the fixup as well.  https://hydra.nixos.org/build/165305672

@OfBorg build libredirect

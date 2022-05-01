From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use gcc11 for riscv
Date: Sun, 01 May 2022 11:46:24 +0000
Message-ID: <170991.c1114212806@nixpkgs.nixlore.dev>
In-Reply-To: <170991@nixpkgs.nixlore.dev>
References: <170991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170991#issuecomment-1114212806
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps.  The difference is in platforms that noone's tried yet (and specified explicitly there).  No idea if the change will help them or harm them.  I'd probably leave the default be for 22.05 for those reasons.

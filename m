From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos test ref/04 better control test env symbols
Date: Fri, 20 Aug 2021 16:43:16 +0000
Message-ID: <125992.c902820537@nixpkgs.nixlore.dev>
In-Reply-To: <125992@nixpkgs.nixlore.dev>
References: <125992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125992#issuecomment-902820537
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this MR broke various tests and I wonder whose "responsibility" will it be to fix them again.  Examples on a quick glance:
https://hydra.nixos.org/build/150396384
https://hydra.nixos.org/build/150396714
https://hydra.nixos.org/build/150396679

From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: add Olimex A64 OLinuXino
Date: Sat, 22 Jan 2022 19:27:51 +0000
Message-ID: <156034.c1019343817@nixpkgs.nixlore.dev>
In-Reply-To: <156034@nixpkgs.nixlore.dev>
References: <156034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156034#issuecomment-1019343817
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then my assumptions hold. Thanks for confirming.

The boot entries don't have a menu to pick from, in U-Boot. It's a semi-baked-in list of targets it tries to boot from.

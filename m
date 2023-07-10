From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: split mount, login and swap utils into their own outputs
Date: Mon, 10 Jul 2023 05:56:34 +0000
Message-ID: <236463.c1628284390@nixpkgs.nixlore.dev>
In-Reply-To: <236463@nixpkgs.nixlore.dev>
References: <236463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236463#issuecomment-1628284390
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have some initrd issues, surely because of this:
https://hydra.nixos.org/build/227078771/nixlog/3/tail

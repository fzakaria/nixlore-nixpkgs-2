From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages: 5.4 -> 5.10
Date: Thu, 01 Apr 2021 18:50:50 +0000
Message-ID: <117961.c812103374@nixpkgs.nixlore.dev>
In-Reply-To: <117961@nixpkgs.nixlore.dev>
References: <117961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117961#issuecomment-812103374
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it won't build on i686: https://hydra.nixos.org/build/140600424  (reproduced locally, is one of issues blocking `nixos-unstable` channel)

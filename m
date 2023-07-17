From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Linux kernel updates 2023-07-05
Date: Mon, 17 Jul 2023 14:58:45 +0000
Message-ID: <241759.c1638321869@nixpkgs.nixlore.dev>
In-Reply-To: <241759@nixpkgs.nixlore.dev>
References: <241759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241759#issuecomment-1638321869
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> linux-rt_5_4: 5.4.242-rt81 -> 5.4.248-rt83

The build broke on Hydra, simultaneously with the version update:
https://hydra.nixos.org/build/226948220

(also on 23.05)

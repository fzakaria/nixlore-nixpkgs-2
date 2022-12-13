From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.7 -> 1.8
Date: Tue, 13 Dec 2022 07:45:00 +0000
Message-ID: <203221.c1347876004@nixpkgs.nixlore.dev>
In-Reply-To: <203221@nixpkgs.nixlore.dev>
References: <203221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203221#issuecomment-1347876004
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * we might want to support this via the NixOS module

This may be done similar to the KWin's approach:

https://github.com/NixOS/nixpkgs/blob/4ec2521ebb93a60b46d5d771b10294b760243c61/nixos/modules/services/x11/desktop-managers/plasma5.nix#L263-L268

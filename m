From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpd: switch to DynamicUser
Date: Thu, 30 Dec 2021 08:20:36 +0000
Message-ID: <139873.c1002921053@nixpkgs.nixlore.dev>
In-Reply-To: <139873@nixpkgs.nixlore.dev>
References: <139873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139873#issuecomment-1002921053
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit broke a test and it's now blocking the `nixos-unstable` channel.
https://hydra.nixos.org/build/162575182

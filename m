From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-channel: only try to remove the nix-channel binary if it exists
Date: Sun, 23 Jul 2023 15:35:02 +0000
Message-ID: <245038.c1646871094@nixpkgs.nixlore.dev>
In-Reply-To: <245038@nixpkgs.nixlore.dev>
References: <245038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245038#issuecomment-1646871094
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Also, #238557 introduces a simple switch to disable individual commands, which would be a cleaner way to implement this.~~

EDIT: this doesn't currently include `nix-channel`.

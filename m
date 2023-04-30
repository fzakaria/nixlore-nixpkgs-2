From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] With lib is bad
Date: Sun, 30 Apr 2023 11:34:22 +0000
Message-ID: <229030.rc1181215095@nixpkgs.nixlore.dev>
In-Reply-To: <229030@nixpkgs.nixlore.dev>
References: <229030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229030#discussion_r1181215095
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-initrd-networkd-ssh.nix b/nixos/tests/systemd-initrd-networkd-ssh.nix
> @@ -2,9 +2,9 @@ import ./make-test-python.nix ({ lib, ... }: {
>    name = "systemd-initrd-network-ssh";
>    meta.maintainers = [ lib.maintainers.elvishjerricco ];

I swear I didn't change this!

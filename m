From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tezos-node: init at 11.1
Date: Wed, 10 Nov 2021 07:34:58 +0000
Message-ID: <143320.rc746311216@nixpkgs.nixlore.dev>
In-Reply-To: <143320.rc745913028@nixpkgs.nixlore.dev>
References: <143320@nixpkgs.nixlore.dev> <143320.rc745913028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143320#discussion_r746311216
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/tezos/common.nix b/nixos/modules/services/blockchain/tezos/common.nix
> @@ -0,0 +1,98 @@
> +# SPDX-FileCopyrightText: 2021 TQ Tezos <https://tqtezos.com/>
> +#
> +# SPDX-License-Identifier: LicenseRef-MIT-TQ
> +

This whole file is copied from Serokell, do I need their permission to remove the license header? cc @balsoft

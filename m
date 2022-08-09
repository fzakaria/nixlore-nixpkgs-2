From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Tue, 09 Aug 2022 23:07:28 +0000
Message-ID: <176025.rc941873790@nixpkgs.nixlore.dev>
In-Reply-To: <176025.patch.aa82e13c8f27@nixpkgs.nixlore.dev>
References: <176025@nixpkgs.nixlore.dev> <176025.patch.aa82e13c8f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176025#discussion_r941873790
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -584,6 +584,10 @@
>    ./services/misc/matrix-conduit.nix
>    ./services/misc/mautrix-facebook.nix
>    ./services/misc/mautrix-telegram.nix
> +  ./services/misc/mantisbt.nix
> +  ./services/misc/mathics.nix
> +  ./services/misc/matrix-synapse.nix

I think you added these lines by accident.

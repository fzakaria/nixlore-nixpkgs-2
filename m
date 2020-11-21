From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/packetbeat: Add packetbeat module
Date: Sat, 21 Nov 2020 16:18:00 +0000
Message-ID: <97152.rc528213552@nixpkgs.nixlore.dev>
In-Reply-To: <97152.rc528208588@nixpkgs.nixlore.dev>
References: <97152@nixpkgs.nixlore.dev> <97152.rc528208588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97152#discussion_r528213552
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/packetbeat.nix b/nixos/modules/services/logging/packetbeat.nix
> @@ -0,0 +1,269 @@
> [...]
> +                for the configuration options available.
> +              '';
> +            };
> +          };
> +        };
> +        default = {};
> +        description = ''
> +          Any other configuration options you want to add.

I added it in the latest commit

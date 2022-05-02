From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qemu 6.2.0->7.0.0 causes colima to hard-crash M1 Macbook Pro
Date: Mon, 02 May 2022 17:34:42 +0000
Message-ID: <171283.c1115158052@nixpkgs.nixlore.dev>
In-Reply-To: <171283@nixpkgs.nixlore.dev>
References: <171283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171283#issuecomment-1115158052
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤔 I think we could just upgrade https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/virtualization/lima/default.nix#L11 and it should solve your issue yes

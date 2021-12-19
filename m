From: "cstroe" <cstroe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-kcm allows you to install themes which cannot work
Date: Sun, 19 Dec 2021 15:51:51 +0000
Message-ID: <99070.c997414976@nixpkgs.nixlore.dev>
In-Reply-To: <99070@nixpkgs.nixlore.dev>
References: <99070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99070#issuecomment-997414976
X-GitHub-Login: cstroe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it seems like there was already a discussion about this on #98997, and the [recommendation is to have a custom nix script imported into the main config](https://discourse.nixos.org/t/sddm-background-image/5495/2).

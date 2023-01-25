From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: future dxvk `setup_dxvk.sh` script removal
Date: Wed, 25 Jan 2023 21:13:29 +0000
Message-ID: <202865.c1404230918@nixpkgs.nixlore.dev>
In-Reply-To: <202865@nixpkgs.nixlore.dev>
References: <202865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202865#issuecomment-1404230918
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a nix-gaming repository that contains such derivation: https://github.com/fufexan/nix-gaming/blob/master/pkgs/wineprefix-preparer/default.nix
It also handles vkd3d-proton: https://github.com/fufexan/nix-gaming/blob/master/pkgs/vkd3d-proton/default.nix

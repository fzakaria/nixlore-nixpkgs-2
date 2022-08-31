From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: generate flake.nix alongside configuration.nix
Date: Wed, 31 Aug 2022 05:13:48 +0000
Message-ID: <189048.c1232472126@nixpkgs.nixlore.dev>
In-Reply-To: <189048@nixpkgs.nixlore.dev>
References: <189048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189048#issuecomment-1232472126
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be guarded behind a CLI parameter and be opt-in as flakes are not stable.

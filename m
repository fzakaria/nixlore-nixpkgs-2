From: "iamevn" <iamevn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config doesn't "respect" mount options
Date: Sat, 05 Feb 2022 02:30:11 +0000
Message-ID: <146177.c1030503580@nixpkgs.nixlore.dev>
In-Reply-To: <146177@nixpkgs.nixlore.dev>
References: <146177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146177#issuecomment-1030503580
X-GitHub-Login: iamevn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

then should `hardware-configuration.nix` be kept unedited from `nixos-generate-config` and have desired mount options overridden in `configuration.nix`?

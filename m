From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 22.0.4 -> 22.1.1
Date: Sat, 11 Jun 2022 06:32:10 +0000
Message-ID: <170003.c1152867218@nixpkgs.nixlore.dev>
In-Reply-To: <170003@nixpkgs.nixlore.dev>
References: <170003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170003#issuecomment-1152867218
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build regressed on aarch64-darwin, most likely due to this update: https://hydra.nixos.org/build/180201006

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: fix darwin build
Date: Wed, 17 Nov 2021 08:29:31 +0000
Message-ID: <146352.c971348212@nixpkgs.nixlore.dev>
In-Reply-To: <146352@nixpkgs.nixlore.dev>
References: <146352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146352#issuecomment-971348212
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg shows breakage on aarch64-darwin, but it apparently never built there: https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/mariadb.aarch64-darwin/all

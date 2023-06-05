From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.24 -> 3.1.41, llvmPackages_16: 16.0.1 -> 16.0.6, binaryen: 112 -> 113
Date: Mon, 05 Jun 2023 04:35:12 +0000
Message-ID: <235624.c1576028600@nixpkgs.nixlore.dev>
In-Reply-To: <235624@nixpkgs.nixlore.dev>
References: <235624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235624#issuecomment-1576028600
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofBorg build
I don't know what's happening, but I'm getting another hash error locally
```
error: hash mismatch in fixed-output derivation '/nix/store/7i99sg5pzmp5kkfbpj85vjrl7n5wziaj-emscripten-node-modules-3.1.39-npm-deps.drv':
         specified: sha256-NSpVXssXwx+94E1qhM3tt2fN2G0EuvPZSN+Xep2IRs8=
            got:    sha256-QlKm6UvPUa7+VJ9ZvXdxYZzK+U96Ju/oAHPhZ/hyv/I=
```

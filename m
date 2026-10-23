From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUDA-Team: migrate from `cudatoolkit` to `cudaPackages`
Date: Fri, 23 Oct 2026 07:58:16 +0000
Message-ID: <232501.c6360289621@nixpkgs.nixlore.dev>
In-Reply-To: <232501@nixpkgs.nixlore.dev>
References: <232501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232501#issuecomment-6360289621
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an update, everything in tree has been migrated except 
- https://github.com/NixOS/nixpkgs/pull/567250
- pkgs/development/python-modules/tensorflow/bin.nix
- pkgs/development/libraries/science/math/libtorch/test/default.nix

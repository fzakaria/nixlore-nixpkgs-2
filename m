From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gajim broken since 21.05
Date: Thu, 05 Aug 2021 04:43:15 +0000
Message-ID: <132632.c893159735@nixpkgs.nixlore.dev>
In-Reply-To: <132632@nixpkgs.nixlore.dev>
References: <132632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132632#issuecomment-893159735
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you've installed everything from the same version of nixpkgs it can't have different glibc versions. However user needs to keep the independent nixos/nix-env/home-manager installations in sync as needed.
